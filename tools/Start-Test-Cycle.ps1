[CmdletBinding()]
param([string]$ProjectRoot,[string]$GameRoot,[string]$WorkshopRoot,[string]$LauncherPath,
      [switch]$NoGitPull,[switch]$NoWatcher,[switch]$Force)
# MAY 2 (test): pull Git, verify the Workshop pack is the published release,
# mark the start of a test cycle in AULORIAN_BUG_STATUS.txt, start the watcher.
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'Aulorian.Handoff.psm1') -Force -DisableNameChecking
$P=Get-HOProject $ProjectRoot
if (-not $LauncherPath) {$LauncherPath=Join-Path $env:APPDATA 'The Creative Assembly/Launcher/20190104-moddata.dat'}

if (-not $NoGitPull) {
    Write-Output 'Dang lay ban moi nhat tu Git...'
    $pull=Invoke-HOGit $P @('pull','--no-rebase','--no-edit') -AllowFail
    if ($pull.Code -ne 0) {Write-Output ('CANH BAO: git pull loi, dang dung ban Git cu: '+$pull.Output)}
}
$R=Read-HOJson $P.Release
if (-not $R) {throw 'Chua co handoff/RELEASE.json. May 1 chua phat hanh ban nao de test.'}
$game=Find-HOGameRoot $P $GameRoot
$pack=Get-HOWorkshopPack $game $R.workshop_item $R.pack $WorkshopRoot
$problems=@();$notes=@()
$observed='MISSING';$bytes=0
if (Test-Path -LiteralPath $pack) {
    Write-Output ('Dang kiem SHA256 cua pack Workshop (lan dau co the mat 1-2 phut): '+$pack)
    $h=Get-HOFileSha $pack $P;$observed=$h.Sha256;$bytes=$h.Bytes
    if ($observed -ne $R.sha256) {$problems+=('Pack Workshop KHONG khop ban phat hanh '+$R.release+': SHA '+$observed+' / can '+$R.sha256+'. Steam chua tai ban moi hoac file hong.')}
} else {$problems+=('Khong thay pack Workshop: '+$pack+'. Hay Subscribe item '+$R.workshop_item+' va cho Steam tai xong.')}
$dataCopy=Join-Path $game ('data/'+$R.pack)
if (Test-Path -LiteralPath $dataCopy) {$problems+=('Co ban copy cung ten trong data: '+$dataCopy+'. Launcher co the nap ban nay thay vi Workshop; hay di chuyen no ra khoi data (khong xoa).')}
$entry=Get-HOLauncherEntry $LauncherPath $R.pack
if (-not $entry) {$notes+='Khong doc duoc danh sach mod cua launcher; hay tu kiem tra mod da bat.'}
elseif (-not $entry.active) {$problems+='Mod dang TAT trong launcher. Bat mod roi chay lai.'}
elseif ([IO.Path]::GetFullPath([string]$entry.packfile) -ne [IO.Path]::GetFullPath($pack)) {$problems+=('Launcher dang tro toi '+$entry.packfile+', khong phai ban Workshop.')}
$ws=if ($R.PSObject.Properties['workshop'] -and $R.workshop) {[string]$R.workshop.status} else {'UNKNOWN'}
if ($ws -ne 'CONFIRMED') {$notes+=('May 1 chua xac nhan upload Workshop (trang thai '+$ws+').')}

$cycle=[datetime]::Now.ToString('yyyyMMdd-HHmmss')
$ok=($problems.Count -eq 0)
$lines=@(('=== TEST CYCLE START | '+$cycle+' | release '+$R.release+' ==='),
    ('Thoi gian: '+[datetime]::Now.ToString('o')),
    ('Ban phat hanh: '+$R.release+' | pack '+$R.pack+' | SHA can co '+$R.sha256),
    ('Pack Workshop tren may test: '+$pack),
    ('SHA256 do thuc te: '+$observed+' | bytes '+$bytes),
    ('Kiem tra pack: '+$(if ($ok) {'KHOP - san sang test'} else {'LOI - khong test ban nay'})))
$lines+=@($problems | ForEach-Object {'Loi: '+$_})+@($notes | ForEach-Object {'Ghi chu: '+$_})
Add-HOStatus $P $lines
Set-HOLocal $P @{Cycle=@{Id=$cycle;Release=$R.release;Started=[datetime]::Now.ToString('o');PackOk=$ok;Sha256=$observed}}

Write-Output ''
Write-Output ('Chu ky test '+$cycle+' cho ban '+$R.release)
foreach ($l in $problems) {Write-Output ('LOI: '+$l)}
foreach ($l in $notes) {Write-Output ('Ghi chu: '+$l)}
if (-not $ok -and -not $Force) {
    Write-Output 'Dung lai: pack chua dung. Sua loi tren roi chay lai. Chay Finish-Test-Cycle de bao loi nay ve May 1 neu can.'
    exit 2
}
Write-Output ''
Write-Output 'CAN TEST:'
foreach ($c in @($R.checklist)) {Write-Output (' - ['+$c.id+'] '+$c.steps+' | Mong doi: '+$c.expect)}
if (-not $NoWatcher) {
    Start-Process -FilePath (Join-Path $P.Root 'Start-Aulorian-Test.cmd') -WorkingDirectory $P.Root | Out-Null
    Write-Output 'Da bat Aulorian Test Watcher (icon o khay he thong). Gio mo launcher va vao game.'
}
Write-Output 'Test xong va thoat game thi chay May2-Ket-Thuc-Test.cmd.'
exit 0
