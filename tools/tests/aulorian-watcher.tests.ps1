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
foreach ($q in @($s,$s2,$s3,$s4,$s5,$restarted)) {Stop-AWState $q ([datetime]::Now)}
Write-AWJson (Join-Path $testRoot 'test-results.json') @{Passed=@($passed.ToArray());Count=$passed.Count;ActualGameLaunched=$false;ProjectBugStatusModified=$false}
Write-Output "ALL PASSED: $($passed.Count). Isolated evidence: $testRoot"
