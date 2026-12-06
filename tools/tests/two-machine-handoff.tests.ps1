$ErrorActionPreference='Stop'
# End-to-end check of the two-machine loop with temporary Git repos and a small fake pack.
# Never touches the real project, game, launcher, Steam or remote.
$tools=Split-Path -Parent $PSScriptRoot
$root=Join-Path $env:TEMP ('aulorian-handoff-tests-'+[guid]::NewGuid().ToString('N'))
[IO.Directory]::CreateDirectory($root) | Out-Null
$passed=[Collections.ArrayList]::new()
function Check([bool]$Condition,[string]$Name) {if (-not $Condition) {throw "FAIL: $Name"};[void]$passed.Add($Name);Write-Output "PASS: $Name"}
function G([string]$Repo) {$ErrorActionPreference='Continue';$a=@('-C',$Repo)+$args;$o=& git @a 2>&1;if ($LASTEXITCODE -ne 0) {throw ('git '+($args -join ' ')+': '+($o|Out-String))};return ($o|Out-String)}
function Run([string]$Script,[string[]]$Arguments) {
    $ErrorActionPreference='Continue'
    $o=& powershell.exe -NoProfile -ExecutionPolicy Bypass -File (Join-Path $tools $Script) @Arguments 2>&1
    return @{Code=$LASTEXITCODE;Text=($o | Out-String)}
}
function Text([string]$Path) {[IO.File]::ReadAllText($Path)}
$utf8=[Text.UTF8Encoding]::new($false)

# Remote + seed.
$bare=Join-Path $root 'remote.git';G $root init -q --bare $bare | Out-Null
$seed=Join-Path $root 'seed';G $root init -q $seed | Out-Null
G $seed config user.name seed | Out-Null;G $seed config user.email seed@example.invalid | Out-Null
[IO.File]::WriteAllText((Join-Path $seed 'AULORIAN_BUG_STATUS.txt'),"STATUS FILE`n",$utf8)
[IO.File]::WriteAllText((Join-Path $seed '.gitattributes'),"AULORIAN_BUG_STATUS.txt merge=union`nhandoff/FIXES.md merge=union`n",$utf8)
[IO.File]::WriteAllText((Join-Path $seed '.gitignore'),"/config/test-cycle.local.json`n/reports/auto-bugs/`n",$utf8)
$game1=Join-Path $root 'game1';[IO.Directory]::CreateDirectory((Join-Path $game1 'data')) | Out-Null
$pack1=Join-Path $game1 'data/mc_test.pack'
$bytes=New-Object byte[] 4096;(New-Object Random 7).NextBytes($bytes);[IO.File]::WriteAllBytes($pack1,$bytes)
[IO.File]::WriteAllBytes((Join-Path $game1 'data/mc_test.png'),(New-Object byte[] 100))
$sha=(Get-FileHash -LiteralPath $pack1 -Algorithm SHA256).Hash.ToLowerInvariant()
[IO.Directory]::CreateDirectory((Join-Path $seed 'src/campaign')) | Out-Null
[IO.File]::WriteAllText((Join-Path $seed 'src/campaign/active-project-pack.json'),(@{pack='mc_test.pack';bytes=4096;sha256=$sha;path=$pack1} | ConvertTo-Json),$utf8)
[IO.Directory]::CreateDirectory((Join-Path $seed 'handoff')) | Out-Null
[IO.File]::WriteAllText((Join-Path $seed 'handoff/FIXES.md'),"# Fix notes`n",$utf8)
G $seed add -A | Out-Null;G $seed commit -q -m seed | Out-Null;G $seed branch -M main | Out-Null
G $seed remote add origin $bare | Out-Null;G $seed push -q -u origin main | Out-Null
G $bare symbolic-ref HEAD refs/heads/main | Out-Null
$m1=Join-Path $root 'm1';$m2=Join-Path $root 'm2'
G $root clone -q $bare $m1 | Out-Null;G $root clone -q $bare $m2 | Out-Null
foreach ($m in $m1,$m2) {G $m config user.name tester | Out-Null;G $m config user.email tester@example.invalid | Out-Null}

# Machine 1 publishes T1.
[IO.File]::AppendAllText((Join-Path $m1 'handoff/FIXES.md'),"`n## T1`nSua: probe. O dau: script X. Nhu the nao: doc UnitList.`n",$utf8)
$next=@{release='T1';fixes=@('BROWSER-CARD-001: probe');checklist=@(@{id='BROWSER-CARD-001';steps='Mo Building Browser';expect='Co the unit'},@{id='CAM-001';steps='Chon lord';expect='Khong crash'})}
[IO.File]::WriteAllText((Join-Path $m1 'handoff/next-release.json'),($next | ConvertTo-Json -Depth 5),$utf8)
$r=Run 'Publish-Fix-Release.ps1' @('-ProjectRoot',$m1)
Check ($r.Code -eq 0) ('publish succeeds: '+$r.Text)
$rel=Text (Join-Path $m1 'handoff/RELEASE.json') | ConvertFrom-Json
Check ($rel.sha256 -eq $sha -and $rel.workshop.status -eq 'PENDING_UPLOAD' -and $rel.workshop.expected_file_size -eq 4196) 'release manifest has real SHA, pending upload, pack+preview size'
Check (-not (Test-Path (Join-Path $m1 'handoff/next-release.json')) -and (Test-Path (Join-Path $m1 'handoff/releases/T1.json'))) 'draft archived per release'
Check ((G $bare log --oneline -1 main) -match 'Release T1') 'release pushed to Git'
$r=Run 'Publish-Fix-Release.ps1' @('-ProjectRoot',$m1)
Check ($r.Code -ne 0) 'publishing without a new draft is refused'
[IO.File]::WriteAllText((Join-Path $m1 'handoff/next-release.json'),((@{release='T9';fixes=@('x');checklist=@(@{id='A';steps='s';expect='e'})}) | ConvertTo-Json -Depth 5),$utf8)
$r=Run 'Publish-Fix-Release.ps1' @('-ProjectRoot',$m1,'-NoPush')
Check ($r.Code -ne 0 -and $r.Text -match 'FIXES.md') 'release without written fix notes is refused'
Remove-Item (Join-Path $m1 'handoff/next-release.json')

# Workshop confirmation from canned Steam answers.
$old=Join-Path $root 'old.json';$good=Join-Path $root 'good.json';$bad=Join-Path $root 'bad.json'
$nowUnix=[int64]([datetimeoffset]::UtcNow.ToUnixTimeSeconds())
foreach ($pair in @(@($old,($nowUnix-86400),4196),@($good,$nowUnix,4196),@($bad,$nowUnix,9))) {
    [IO.File]::WriteAllText($pair[0],('{"response":{"publishedfiledetails":[{"result":1,"time_updated":'+$pair[1]+',"file_size":"'+$pair[2]+'"}]}}'),$utf8)
}
$r=Run 'Confirm-Workshop-Release.ps1' @('-ProjectRoot',$m1,'-DetailsJsonFile',$old,'-NoPush')
Check ($r.Code -eq 4) 'older Workshop upload stays PENDING_UPLOAD'
$r=Run 'Confirm-Workshop-Release.ps1' @('-ProjectRoot',$m1,'-DetailsJsonFile',$bad,'-NoPush')
Check ($r.Text -match 'SIZE_MISMATCH') 'wrong Workshop size is flagged'
$r=Run 'Confirm-Workshop-Release.ps1' @('-ProjectRoot',$m1,'-DetailsJsonFile',$good)
Check ($r.Code -eq 0 -and ((Text (Join-Path $m1 'handoff/RELEASE.json')) | ConvertFrom-Json).workshop.status -eq 'CONFIRMED') 'fresh upload with expected size is CONFIRMED and pushed'

# Machine 2 environment: Workshop copy, launcher entry.
$game2=Join-Path $root 'steam/steamapps/common/Total War WARHAMMER III';[IO.Directory]::CreateDirectory((Join-Path $game2 'data')) | Out-Null
[IO.File]::WriteAllBytes((Join-Path $game2 'Warhammer3.exe'),(New-Object byte[] 1))
$wsDir=Join-Path $root 'steam/steamapps/workshop/content/1142710/3848934392';[IO.Directory]::CreateDirectory($wsDir) | Out-Null
$wsPack=Join-Path $wsDir 'mc_test.pack';[IO.File]::WriteAllBytes($wsPack,$bytes)
$launcher=Join-Path $root 'moddata.dat'
function Set-Launcher([string]$Path,[bool]$Active) {[IO.File]::WriteAllText($launcher,('[{"uuid":"mc_test.pack","active":'+$Active.ToString().ToLower()+',"packfile":"'+$Path.Replace('\','/')+'"}]'),$utf8)}
Set-Launcher $wsPack $true
$args2=@('-ProjectRoot',$m2,'-GameRoot',$game2,'-LauncherPath',$launcher,'-NoWatcher')
$r=Run 'Start-Test-Cycle.ps1' $args2
Check ($r.Code -eq 0 -and $r.Text -match 'BROWSER-CARD-001') ('machine 2 pulls release, verifies Workshop SHA, shows checklist: '+$r.Text)
$st=Text (Join-Path $m2 'AULORIAN_BUG_STATUS.txt')
Check ($st -match '=== TEST CYCLE START \| \d{8}-\d{6} \| release T1 ===' -and $st -match 'KHOP - san sang test' -and $st -match [regex]::Escape($sha)) 'cycle start with measured SHA recorded'

# Watcher output during the cycle + a big file that must stay local.
Import-Module (Join-Path $tools 'AulorianWatcher.Core.psm1') -Force -DisableNameChecking
$aw=New-AWState -ProjectRoot $m2 -GameRoot $game2 -ProfileRoot (Join-Path $root 'profile') -DumpRoot (Join-Path $root 'dumps')
[void](Write-AWIncident $aw $null 'LUA_ERROR' 'SCRIPT ERROR: probe test' @{} ([datetime]::Now))
[IO.File]::WriteAllBytes((Join-Path $aw.Directory 'big.dmp'),(New-Object byte[] (2MB)))
# Machine 1 appends to the same file meanwhile (must merge without conflict).
[IO.File]::AppendAllText((Join-Path $m1 'AULORIAN_BUG_STATUS.txt'),"`nMAY 1 NOTE WHILE TESTING`n",$utf8)
G $m1 commit -q -am 'm1 note' | Out-Null;G $m1 push -q | Out-Null
$res=Join-Path $root 'results.json'
[IO.File]::WriteAllText($res,'{"results":[{"id":"BROWSER-CARD-001","verdict":"FAIL","note":"van khong co the unit"},{"id":"CAM-001","verdict":"PASS","note":""}],"notes":"thu 2 lan"}',$utf8)
$r=Run 'Finish-Test-Cycle.ps1' @('-ProjectRoot',$m2,'-ResultsFile',$res,'-WaitSeconds','0','-MaxFileMB','1')
Check ($r.Code -eq 0) ('finish records and pushes: '+$r.Text)
$remoteStatus=G $bare show main:AULORIAN_BUG_STATUS.txt
Check ($remoteStatus -match '\[FAIL\] BROWSER-CARD-001 - van khong co the unit' -and $remoteStatus -match '\[PASS\] CAM-001') 'verdicts reach Git'
Check ($remoteStatus -match 'MAY 1 NOTE WHILE TESTING' -and $remoteStatus -notmatch '<<<<<<<') 'concurrent appends merge without conflict'
Check ($remoteStatus -match 'LUA_ERROR \| ') 'auto reports of the cycle are listed in the END block'
$tree=G $bare ls-tree '-r' '--name-only' main
Check ($tree -match 'reports/auto-bugs/.+/report.json' -and $tree -notmatch 'big.dmp' -and $remoteStatus -match 'Khong day \(qua lon\)') 'evidence pushed, oversized file kept local and listed'

# Machine 1 reads results.
$r=Run 'Get-Test-Results.ps1' @('-ProjectRoot',$m1)
Check ($r.Code -eq 0 -and $r.Text -match 'DA KET THUC' -and $r.Text -match '\[FAIL\] BROWSER-CARD-001') 'machine 1 pulls and summarizes the cycle'
Check (Test-Path (Join-Path $m1 'build/test-results/latest.md')) 'summary saved for machine 1'

# Machine 2 refusals.
$wrong=[byte[]]$bytes.Clone();$wrong[0]=$wrong[0] -bxor 1;[IO.File]::WriteAllBytes($wsPack,$wrong)
$r=Run 'Start-Test-Cycle.ps1' $args2
Check ($r.Code -eq 2 -and (Text (Join-Path $m2 'AULORIAN_BUG_STATUS.txt')) -match 'KHONG khop ban phat hanh T1') 'stale Workshop download is refused and recorded'
[IO.File]::WriteAllBytes($wsPack,$bytes)
[IO.File]::WriteAllBytes((Join-Path $game2 'data/mc_test.pack'),$bytes)
$r=Run 'Start-Test-Cycle.ps1' $args2
Check ($r.Code -eq 2 -and $r.Text -match 'ban copy cung ten trong data') 'same-name data copy is refused'
Remove-Item (Join-Path $game2 'data/mc_test.pack')
Set-Launcher (Join-Path $game2 'data/other.pack') $true
$r=Run 'Start-Test-Cycle.ps1' $args2
Check ($r.Code -eq 2 -and $r.Text -match 'khong phai ban Workshop') 'launcher pointing to a non-Workshop copy is refused'
Set-Launcher $wsPack $false
$r=Run 'Start-Test-Cycle.ps1' $args2
Check ($r.Code -eq 2 -and $r.Text -match 'TAT') 'disabled mod is refused'
Set-Launcher $wsPack $true
$r=Run 'Start-Test-Cycle.ps1' $args2
Check ($r.Code -eq 0) 'cycle starts again once fixed'

Write-Output ("ALL PASSED: "+$passed.Count+". Temp: "+$root)
