$ErrorActionPreference='Stop'
Import-Module (Join-Path (Split-Path -Parent $PSScriptRoot) 'AulorianWatcher.Core.psm1') -Force -DisableNameChecking
$testRoot=Join-Path $env:TEMP ('aulorian-watcher-tests-'+[guid]::NewGuid().ToString('N'))
[IO.Directory]::CreateDirectory($testRoot) | Out-Null
$passed=[Collections.ArrayList]::new()
function Check([bool]$Condition,[string]$Name) {if (-not $Condition) {throw "FAIL: $Name"};[void]$passed.Add($Name);Write-Output "PASS: $Name"}
function New-Fixture([string]$Name) {
    $root=Join-Path $testRoot $Name;$game=Join-Path $root 'game';$profile=Join-Path $root 'profile';$dumps=Join-Path $root 'dumps'
    foreach ($folder in @($root,$game,$profile,$dumps,(Join-Path $root 'src/campaign'))) {[IO.Directory]::CreateDirectory($folder) | Out-Null}
    [IO.File]::WriteAllText((Join-Path $root 'AULORIAN_BUG_STATUS.txt'),"EXISTING NOTE - CAM-001 OPEN`r`n",[Text.UTF8Encoding]::new($false))
    Write-AWJson (Join-Path $root 'src/campaign/active-project-pack.json') @{pack='test.pack';bytes=0;sha256='DECLARED_TEST_HASH';path=(Join-Path $game 'data/test.pack')}
    return (New-AWState -ProjectRoot $root -GameRoot $game -ProfileRoot $profile -DumpRoot $dumps -ExitGraceSeconds 5)
}
function Records($S,[string]$Kind) {
    return @(Get-ChildItem -LiteralPath $S.Directory -Filter report.json -Recurse | ForEach-Object {[IO.File]::ReadAllText($_.FullName) | ConvertFrom-Json} | Where-Object {$_.Kind -eq $Kind})
}
function Append-Text($Path,[string]$Text) {[IO.File]::AppendAllText($Path,$Text,[Text.UTF8Encoding]::new($false))}
$now=[datetime]::Now
$s=New-Fixture 'lua';$log=Join-Path $s.GameRoot 'script_log_test.txt'
[IO.File]::WriteAllText($log,"old SCRIPT ERROR: historical`n",[Text.Encoding]::UTF8)
Initialize-AWReaders $s
Update-AWProcesses $s @([pscustomobject]@{Id=700;StartTime=$now}) $now
Read-AWLogs $s $now
Check (@(Records $s 'LUA_ERROR').Count -eq 0) 'existing old log errors are not replayed'
Append-Text $log "[out] <1.0s> SCRIPT ERROR: a.lua:12: nil value`n"
Read-AWLogs $s $now.AddSeconds(1)
Check (@(Records $s 'LUA_ERROR').Count -eq 1) 'fresh Lua error creates an incident'
Append-Text $log "[out] <2.0s> SCRIPT ERROR: a.lua:12: nil value`n"
Read-AWLogs $s $now.AddSeconds(2)
Check (@(Records $s 'LUA_ERROR').Count -eq 1 -and $s.Current.LuaSuppressed -eq 1) 'repeated errors deduplicate across timestamps'
$oldContent=[IO.File]::ReadAllText($s.StatusFile)
Check ($oldContent.StartsWith('EXISTING NOTE - CAM-001 OPEN')) 'append preserves prior bug and fix notes'
Check ($oldContent.Contains('NEW - loi script') -and -not $oldContent.Contains('RESOLVED')) 'Lua error is unanalysed, never auto-resolved'
$unicode="SCRIPT ERROR: unicode Tiếng Việt`n";$bytes=[Text.Encoding]::UTF8.GetBytes($unicode)
$split=[Array]::IndexOf($bytes,[byte]0xe1)+1
$stream=[IO.File]::Open($log,[IO.FileMode]::Append);$stream.Write($bytes,0,$split);$stream.Dispose()
Read-AWLogs $s $now.AddSeconds(3)
Check (@(Records $s 'LUA_ERROR').Count -eq 1) 'partial line and UTF-8 character wait for completion'
$stream=[IO.File]::Open($log,[IO.FileMode]::Append);$stream.Write($bytes,$split,$bytes.Length-$split);$stream.Dispose()
Read-AWLogs $s $now.AddSeconds(4)
$unicodeRecord=@(Records $s 'LUA_ERROR' | Where-Object {$_.Message -match 'unicode'})
Check ($unicodeRecord.Count -eq 1 -and $unicodeRecord[0].Message.Contains('Tiếng Việt')) 'split UTF-8 is preserved exactly'
[IO.File]::WriteAllText($log,"SCRIPT ERROR: rotated`n",[Text.UTF8Encoding]::new($false))
Read-AWLogs $s $now.AddSeconds(5)
Check (@(Records $s 'LUA_ERROR').Count -eq 3) 'truncated log is followed from the beginning'
$count=@(Records $s 'LUA_ERROR').Count;(Get-Item -LiteralPath $log).LastWriteTime=[datetime]::Now.AddSeconds(2)
Read-AWLogs $s $now.AddSeconds(6)
Check (@(Records $s 'LUA_ERROR').Count -eq $count) 'touching unchanged content does not replay errors'
$s.MaxLuaIncidents=3
Append-Text $log "SCRIPT ERROR: rate limited`n";Read-AWLogs $s $now.AddSeconds(7)
Check (@(Records $s 'LUA_ERROR').Count -eq 3) 'unique Lua incidents have a per-session cap'

$s2=New-Fixture 'exit';Initialize-AWReaders $s2
Update-AWProcesses $s2 @([pscustomobject]@{Id=701;StartTime=$now}) $now
Update-AWProcesses $s2 @() $now.AddSeconds(1)
Update-AWProcesses $s2 @() $now.AddSeconds(7)
Check (@(Records $s2 'GAME_EXIT_UNKNOWN').Count -eq 1 -and @(Records $s2 'CONFIRMED_CRASH').Count -eq 0) 'game exit alone is not called a crash'
$ev=[pscustomobject]@{Id=1000;RecordId=100;TimeCreated=$now.AddSeconds(2);Message='Faulting application Warhammer3.exe exception 0xc0000005';Xml='<event/>'}
Add-AWWindowsEvent $s2 $ev $now.AddSeconds(8)
Check (@(Records $s2 'CONFIRMED_CRASH').Count -eq 1) 'late Windows crash confirms a previously unknown exit'
Add-AWWindowsEvent $s2 $ev $now.AddSeconds(9)
Add-AWWindowsEvent $s2 ([pscustomobject]@{Id=1001;RecordId=101;TimeCreated=$now.AddSeconds(3);Message='APPCRASH Warhammer3.exe';Xml=''}) $now.AddSeconds(9)
Check (@(Records $s2 'CONFIRMED_CRASH').Count -eq 1 -and $s2.Current.Events.Count -eq 2) '1000/1001 duplicates share one crash report but preserve raw events'
$lateDump=Join-Path $s2.DumpRoot 'Warhammer3.exe.late.dmp'
[IO.File]::WriteAllBytes($lateDump,([Text.Encoding]::ASCII.GetBytes('MDMP'+('x'*60))))
Read-AWDumps $s2 ([datetime]::Now)
$crash=Records $s2 'CONFIRMED_CRASH'
Check (@(Records $s2 'CONFIRMED_CRASH').Count -eq 1 -and @(Get-ChildItem -LiteralPath (Split-Path -Parent $crash.Report) -Filter 'late-dump-*.json').Count -eq 1) 'dump arriving after Windows event attaches without duplicate crash'
Add-AWWindowsEvent $s2 ([pscustomobject]@{Id=1000;RecordId=102;TimeCreated=$now.AddSeconds(3);Message='OtherApp.exe crashed';Xml=''}) $now.AddSeconds(9)
Check (@(Records $s2 'CONFIRMED_CRASH').Count -eq 1) 'unrelated applications are excluded'
Add-AWWindowsEvent $s2 ([pscustomobject]@{Id=1000;RecordId=103;TimeCreated=$now.AddDays(-1);Message='Warhammer3.exe crashed';Xml=''}) $now
Check (@(Records $s2 'CONFIRMED_CRASH').Count -eq 1) 'historical Windows crashes are excluded'

$s3=New-Fixture 'locked';Initialize-AWReaders $s3
$held=[IO.File]::Open($s3.StatusFile,[IO.FileMode]::Open,[IO.FileAccess]::ReadWrite,[IO.FileShare]::None)
try {$rec=Write-AWIncident $s3 $null 'MANUAL_SNAPSHOT' 'locked test' @{} $now} finally {$held.Dispose()}
Check ($s3.Pending.Count -eq 1 -and (Test-Path -LiteralPath $rec.Report)) 'locked TXT queues a durable incident without losing evidence'
Flush-AWPending $s3;Flush-AWPending $s3
$text=[IO.File]::ReadAllText($s3.StatusFile)
Check ($s3.Pending.Count -eq 0 -and ([regex]::Matches($text,[regex]::Escape('AUTO-ID: '+$rec.Id))).Count -eq 1) 'unlock retries append exactly once'
$held=[IO.File]::Open($s3.StatusFile,[IO.FileMode]::Open,[IO.FileAccess]::ReadWrite,[IO.FileShare]::None)
try {$rec2=Write-AWIncident $s3 $null 'MANUAL_SNAPSHOT' 'recover across restart' @{} $now} finally {$held.Dispose()}
$restarted=New-AWState -ProjectRoot $s3.ProjectRoot -GameRoot $s3.GameRoot -ProfileRoot $s3.ProfileRoot -DumpRoot $s3.DumpRoot
Restore-AWPending $restarted
Check ([IO.File]::ReadAllText($s3.StatusFile).Contains('AUTO-ID: '+$rec2.Id)) 'pending status survives watcher restart'

$s4=New-Fixture 'dump';Initialize-AWReaders $s4;Update-AWProcesses $s4 @([pscustomobject]@{Id=704;StartTime=$now}) $now
$dump=Join-Path $s4.DumpRoot 'Warhammer3.exe.test.dmp'
[IO.File]::WriteAllBytes($dump,([Text.Encoding]::ASCII.GetBytes('BAD!'+('x'*60))))
Read-AWDumps $s4 ([datetime]::Now)
Check (@(Records $s4 'CONFIRMED_CRASH').Count -eq 0) 'a dump extension alone does not confirm a crash'
[IO.File]::WriteAllBytes($dump,([Text.Encoding]::ASCII.GetBytes('MDMP'+('x'*60))))
Read-AWDumps $s4 ([datetime]::Now)
Check (@(Records $s4 'CONFIRMED_CRASH').Count -eq 1) 'new minidump signature confirms a crash'
Read-AWDumps $s4 ([datetime]::Now)
Check (@(Records $s4 'CONFIRMED_CRASH').Count -eq 1) 'the same dump is not reported twice'
Stop-AWState $s ([datetime]::Now)
Check (@(Records $s 'WATCHER_STOPPED').Count -eq 1 -and @(Records $s 'GAME_EXIT_UNKNOWN').Count -eq 0) 'stopping watcher does not claim game exited or passed'
$s5=New-Fixture 'unterminated';Initialize-AWReaders $s5;Update-AWProcesses $s5 @([pscustomobject]@{Id=705;StartTime=$now}) $now
$lastLog=Join-Path $s5.GameRoot 'script_log_end.txt';Append-Text $lastLog 'SCRIPT ERROR: final line without newline'
Read-AWLogs $s5 $now.AddSeconds(1);Update-AWProcesses $s5 @() $now.AddSeconds(2);Update-AWProcesses $s5 @() $now.AddSeconds(8)
Check (@(Records $s5 'LUA_ERROR').Count -eq 1) 'unterminated final error line is captured when game session closes'
$s5.LauncherPath=Join-Path $s5.ProjectRoot 'fake-launcher.dat';[IO.File]::WriteAllText($s5.LauncherPath,'fake mod list')
$snap=Write-AWIncident $s5 $null 'MANUAL_SNAPSHOT' 'snapshot launcher test' @{} $now
Check ((Test-Path -LiteralPath (Join-Path (Split-Path -Parent $snap.Report) 'launcher-moddata.dat'))) 'evidence includes configured launcher list without changing it'
$s6=New-Fixture 'native-block';Initialize-AWReaders $s6;Update-AWProcesses $s6 @([pscustomobject]@{Id=706;StartTime=$now}) $now
$nativeLog=Join-Path $s6.GameRoot 'script_log_native.txt'
Append-Text $nativeLog "SCRIPT ERROR, timestamp <110.6s>`n"
Read-AWLogs $s6 $now.AddSeconds(1)
Check (@(Records $s6 'LUA_ERROR').Count -eq 0) 'native generic error header waits for real error and stack'
Append-Text $nativeLog "ERROR: get_faction() supplied nil`n`nstack traceback:`n  script/_lib/lib_campaign_manager.lua:8211`n********************`n"
Read-AWLogs $s6 $now.AddSeconds(2)
Check (@(Records $s6 'LUA_ERROR').Count -eq 1 -and [IO.File]::ReadAllText($s6.StatusFile).Contains('lib_campaign_manager.lua:8211')) 'native block becomes one incident with actual message and stack in TXT'
Append-Text $nativeLog "SCRIPT ERROR, timestamp <273.8s>`nERROR: UIComponent invalid`nstack traceback:`n  lib_common.lua:387`n********************`n"
Read-AWLogs $s6 $now.AddSeconds(3)
Check (@(Records $s6 'LUA_ERROR').Count -eq 2) 'different errors sharing generic SCRIPT ERROR header are retained'
Append-Text $nativeLog "SCRIPT ERROR, timestamp <274s>`nERROR: unfinished block`n"
Read-AWLogs $s6 $now.AddSeconds(4);Read-AWLogs $s6 $now.AddSeconds(7)
Check (@(Records $s6 'LUA_ERROR').Count -eq 3) 'quiet native block flushes without terminator'
Remove-Item -LiteralPath (Join-Path $s6.ProjectRoot 'src/campaign/active-project-pack.json')
[IO.Directory]::CreateDirectory((Join-Path $s6.GameRoot 'data')) | Out-Null
[IO.File]::WriteAllText((Join-Path $s6.GameRoot 'data/mc_agents_of_the_moon_v74_lore_flag.pack'),'fixture only')
$missing=Write-AWIncident $s6 $null 'MANUAL_SNAPSHOT' 'missing metadata test' @{} $now
Check ($missing.Pack.ObservedPack -eq 'mc_agents_of_the_moon_v74_lore_flag.pack') 'missing metadata still reports observed operational filename'
$txt=[IO.File]::ReadAllText($s6.StatusFile)
Check ($txt.Contains('UNKNOWN - metadata unavailable; file not hashed') -and $txt.Contains('Project pack metadata is missing')) 'missing hash has explicit UNKNOWN and warning instead of blank fields'
$s7=New-Fixture 'probe';$plog=Join-Path $s7.GameRoot 'script_log_probe.txt'
[IO.File]::WriteAllText($plog,"",[Text.UTF8Encoding]::new($false))
Initialize-AWReaders $s7
Update-AWProcesses $s7 @([pscustomobject]@{Id=707;StartTime=$now}) $now
Append-Text $plog "[out] <10.0s>  [MC_BROWSER_PROBE] BEGIN run=1 faction=cr_cth_agents_of_the_moon`n[out] <10.1s>  [MC_BROWSER_PROBE] RECORD building=mc_arb_x key=mc_arb_x units=ERR:[string] attempt to index a nil value`n"
Read-AWLogs $s7 $now.AddSeconds(1)
Check (@(Records $s7 'BROWSER_PROBE').Count -eq 0 -and @(Records $s7 'LUA_ERROR').Count -eq 0) 'probe lines wait for END and never count as Lua errors'
Append-Text $plog "[out] <11.0s>  [MC_BROWSER_PROBE] UNITLIST building=mc_arb_x children=0 visible=true units=`n[out] <11.1s>  [MC_BROWSER_PROBE] END run=1 nodes=7 buildings=2`n"
Read-AWLogs $s7 $now.AddSeconds(2)
$probeText=[IO.File]::ReadAllText($s7.StatusFile)
Check (@(Records $s7 'BROWSER_PROBE').Count -eq 1 -and $probeText.Contains('| UNITLIST building=mc_arb_x children=0') -and $probeText.Contains('| END run=1 nodes=7') -and $probeText.Contains('| BEGIN run=1')) 'probe run becomes one TXT record with every result line'
Check ($probeText.Contains('RESULT - so lieu runtime cua probe') -and -not $probeText.Contains('RESOLVED')) 'probe record is labelled runtime data, never auto-resolved'
Append-Text $plog "[out] <12.0s>  [MC_BROWSER_PROBE] BEGIN run=2 faction=x`n"
Read-AWLogs $s7 $now.AddSeconds(3)
Update-AWProcesses $s7 @() $now.AddSeconds(4);Update-AWProcesses $s7 @() $now.AddSeconds(10)
Check (@(Records $s7 'BROWSER_PROBE').Count -eq 2 -and [IO.File]::ReadAllText($s7.StatusFile).Contains('ket qua co the thieu')) 'incomplete probe run is still written when the game closes'
$s7.MaxProbeRecords=2
Append-Text $plog "[MC_BROWSER_PROBE] END run=3`n";Read-AWLogs $s7 $now.AddSeconds(11)
Check (@(Records $s7 'BROWSER_PROBE').Count -eq 2) 'probe records are capped per watcher run'
$wroot=Join-Path $testRoot 'workshop';$wgame=Join-Path $wroot 'lib/steamapps/common/Total War WARHAMMER III'
foreach ($folder in @($wgame,(Join-Path $wroot 'src/campaign'),(Join-Path $wroot 'profile'),(Join-Path $wroot 'dumps'),(Join-Path $wroot 'lib/steamapps/workshop/content/1142710/3848934392'))) {[IO.Directory]::CreateDirectory($folder) | Out-Null}
[IO.File]::WriteAllText((Join-Path $wroot 'AULORIAN_BUG_STATUS.txt'),"",[Text.UTF8Encoding]::new($false))
Write-AWJson (Join-Path $wroot 'src/campaign/active-project-pack.json') @{pack='test.pack';bytes=12;sha256='DECLARED_TEST_HASH'}
$s8=New-AWState -ProjectRoot $wroot -GameRoot $wgame -ProfileRoot (Join-Path $wroot 'profile') -DumpRoot (Join-Path $wroot 'dumps') -ExitGraceSeconds 5
$noPack=Get-AWPackInfo $s8
Check ($noPack.Warning -like 'Operational pack not found*' -and -not $noPack.ContainsKey('ObservedPath')) 'missing pack in both data and Workshop still warns'
[IO.File]::WriteAllText((Join-Path $wroot 'lib/steamapps/workshop/content/1142710/3848934392/test.pack'),'fixture pack')
$wsPack=Get-AWPackInfo $s8
Check (-not $wsPack.ContainsKey('Warning') -and $wsPack.PackSource -eq 'workshop' -and $wsPack.SizeMatchesMetadata) 'Workshop pack on the test machine is found without a false warning'
foreach ($q in @($s,$s2,$s3,$s4,$s5,$s6,$s7,$s8,$restarted)) {Stop-AWState $q ([datetime]::Now)}
Write-AWJson (Join-Path $testRoot 'test-results.json') @{Passed=@($passed.ToArray());Count=$passed.Count;ActualGameLaunched=$false;ProjectBugStatusModified=$false}
Write-Output "ALL PASSED: $($passed.Count). Isolated evidence: $testRoot"
