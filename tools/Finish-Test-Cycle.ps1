[CmdletBinding()]
param([string]$ProjectRoot,[string]$ResultsFile,[switch]$NoPush,[int]$MaxFileMB=45,[int]$WaitSeconds=40)
# MAY 2 (test): record verdicts for this cycle, then push the bug status file and
# this cycle's watcher evidence to Git so machine 1 can fix from it.
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'Aulorian.Handoff.psm1') -Force -DisableNameChecking
$P=Get-HOProject $ProjectRoot
$local=Read-HOJson $P.Local
if (-not $local -or -not $local.PSObject.Properties['Cycle'] -or -not $local.Cycle) {
    if ($local -and $local.PSObject.Properties['LastCycle'] -and $local.LastCycle -and -not $NoPush) {
        # Results were already recorded and committed; only the push is retried.
        $r=Sync-HOGit $P ('Test results '+$local.LastCycle.Release+' cycle '+$local.LastCycle.Id) @('AULORIAN_BUG_STATUS.txt')
        if ($r.Pushed) {Write-Output 'Da day ket qua chu ky truoc len Git.';exit 0}
        Write-Output ('CHUA DAY DUOC: '+$r.Error);exit 3
    }
    throw 'Chua co chu ky test nao. Chay May2-Bat-Dau-Test.cmd truoc.'
}
$Cy=$local.Cycle
$R=Read-HOJson $P.Release

# The watcher writes its exit report about 25 s after the game closes.
$deadline=[datetime]::Now.AddSeconds($WaitSeconds)
while (@(Get-Process -Name Warhammer3 -ErrorAction SilentlyContinue).Count -gt 0) {
    Write-Output 'Game van dang chay. Hay thoat game; script se doi...'
    Start-Sleep -Seconds 5
    $deadline=[datetime]::Now.AddSeconds($WaitSeconds)
}
while ([datetime]::Now -lt $deadline) {Start-Sleep -Seconds 2}

$verdicts=@();$free=''
$given=if ($ResultsFile) {Read-HOJson $ResultsFile} else {$null}
foreach ($item in @($R.checklist)) {
    $v='';$n=''
    if ($given) {
        $g=@($given.results | Where-Object {$_.id -eq $item.id})
        if ($g.Count) {$v=[string]$g[0].verdict;$n=[string]$g[0].note}
    } else {
        Write-Output ('['+$item.id+'] '+$item.steps);Write-Output ('   Mong doi: '+$item.expect)
        while ($v -notin 'PASS','FAIL','SKIP') {$v=(Read-Host '   Ket qua (PASS / FAIL / SKIP)').Trim().ToUpperInvariant()}
        $n=Read-Host '   Mo ta ngan (thay gi, o dau; Enter de bo qua)'
    }
    if ($v -notin 'PASS','FAIL','SKIP') {$v='SKIP';$n='Khong co ket qua. '+$n}
    $verdicts+=('['+$v+'] '+$item.id+' - '+$n)
}
if ($given) {if ($given.PSObject.Properties['notes']) {$free=[string]$given.notes}} else {$free=Read-Host 'Ghi chu chung / loi khac thay duoc (Enter de bo qua)'}

# Evidence: watcher run folders written since the cycle began.
$started=ConvertTo-HODate $Cy.Started
$evidence=@();$skipped=@()
$auto=Join-Path $P.Root 'reports/auto-bugs'
foreach ($d in @(Get-ChildItem -LiteralPath $auto -Directory -ErrorAction SilentlyContinue | Where-Object {$_.LastWriteTime -ge $started.AddMinutes(-1)})) {
    foreach ($f in @(Get-ChildItem -LiteralPath $d.FullName -File -Recurse)) {
        $rel=$f.FullName.Substring($P.Root.Length).TrimStart('\','/').Replace('\','/')
        if ($f.Length -gt $MaxFileMB*1MB) {$skipped+=($rel+' ('+[Math]::Round($f.Length/1MB)+' MB, giu tren may test)')} else {$evidence+=$rel}
    }
}
$ids=@(Get-HOAutoIdsSince $P ('=== TEST CYCLE START | '+$Cy.Id+' '))
$lines=@(('=== TEST CYCLE END | '+$Cy.Id+' | release '+$Cy.Release+' ==='),
    ('Thoi gian: '+[datetime]::Now.ToString('o')),
    ('Pack dung ban phat hanh: '+$(if ($Cy.PackOk) {'CO (SHA '+$Cy.Sha256+')'} else {'KHONG - ket qua khong dai dien cho ban '+$Cy.Release})),
    'Ket qua theo checklist:')+$verdicts
$lines+=('Ghi chu nguoi test: '+$(if ($free) {$free} else {'(khong)'}))
$lines+=('Bao cao tu dong trong chu ky nay: '+$ids.Count)
$lines+=@($ids | ForEach-Object {'  - '+$_.Kind+' | '+$_.Id+' | '+$_.Message})
$lines+=('Bang chung day len Git: '+$evidence.Count+' file trong reports/auto-bugs')
$lines+=@($skipped | ForEach-Object {'  Khong day (qua lon): '+$_})
$lines+='=== END TEST CYCLE ==='
Add-HOStatus $P $lines
Set-HOLocal $P @{Cycle=$null;LastCycle=$Cy}
Write-Output ($lines -join [Environment]::NewLine)
if ($NoPush) {exit 0}
$fail=@($verdicts | Where-Object {$_ -like '`[FAIL`]*'}).Count
$r=Sync-HOGit $P ('Test results '+$Cy.Release+' cycle '+$Cy.Id+' ('+$fail+' FAIL, '+$ids.Count+' auto reports)') @('AULORIAN_BUG_STATUS.txt') $evidence
if ($r.Pushed) {Write-Output 'Da day ket qua len Git. May 1 co the lay ve.'} else {Write-Output ('CHUA DAY DUOC: '+$r.Error+' Ket qua da luu trong file, chay lai script nay hoac tu git push.');exit 3}
exit 0
