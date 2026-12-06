Set-StrictMode -Version 2

function Get-AWHash([string]$Text) {
    $h=[Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($h.ComputeHash([Text.Encoding]::UTF8.GetBytes($Text)))).Replace('-','').ToLowerInvariant() } finally { $h.Dispose() }
}
function Write-AWJson($Path,$Value) {
    $parent=Split-Path -Parent $Path
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    [IO.File]::WriteAllText($Path,($Value | ConvertTo-Json -Depth 15),[Text.UTF8Encoding]::new($false))
}
function Get-AWProperty($Value,[string]$Name) {
    if ($null -eq $Value) {return $null}
    if ($Value -is [Collections.IDictionary]) {if ($Value.Contains($Name)) {return $Value[$Name]};return $null}
    if ($Value.PSObject.Properties[$Name]) {return $Value.$Name}
    return $null
}
function New-AWState {
    param([string]$ProjectRoot,[string]$GameRoot,[string]$ProfileRoot,[string]$DumpRoot,
          [datetime]$Now=[datetime]::Now,[int]$ExitGraceSeconds=25)
    $root=[IO.Path]::GetFullPath($ProjectRoot)
    $id=$Now.ToString('yyyyMMdd-HHmmss')+'-'+[guid]::NewGuid().ToString('N').Substring(0,8)
    $dir=Join-Path $root "reports/auto-bugs/$id"
    [IO.Directory]::CreateDirectory($dir) | Out-Null
    return @{
        ProjectRoot=$root; GameRoot=$GameRoot; ProfileRoot=$ProfileRoot; DumpRoot=$DumpRoot
        Started=$Now; RunId=$id; Directory=$dir; StatusFile=(Join-Path $root 'AULORIAN_BUG_STATUS.txt')
        Sessions=[Collections.ArrayList]::new(); Current=$null; Readers=@{}; SeenEvents=@{}; SeenDumps=@{}
        Pending=[Collections.ArrayList]::new(); Incidents=0; LastMessage='Waiting for Warhammer3'; LastError=''
        ExitGraceSeconds=$ExitGraceSeconds; MaxLuaIncidents=10; MaxDumpBytes=128MB; MaxSnapshotBytes=160MB
        Stopped=$false; TestNote=''; LauncherPath=''
        ProbeLines=[Collections.ArrayList]::new(); ProbeRecords=0; MaxProbeRecords=6; MaxProbeLines=400
    }
}
function Get-AWLogs($State) {
    $result=@()
    if ($State.GameRoot -and (Test-Path -LiteralPath $State.GameRoot)) {
        $result+=@(Get-ChildItem -LiteralPath $State.GameRoot -File -ErrorAction SilentlyContinue |
            Where-Object { $_.Name -match '(?i)(log.*\.(txt|log)$)' })
    }
    $folder=Join-Path $State.ProfileRoot 'logs'
    if (Test-Path -LiteralPath $folder) {
        $result+=@(Get-ChildItem -LiteralPath $folder -File -Recurse -ErrorAction SilentlyContinue |
            Where-Object { $_.Extension -in '.txt','.log' } | Select-Object -First 100)
    }
    return @($result | Sort-Object FullName -Unique)
}
function Get-AWWorkshopPack($State,[string]$Name) {
    # <library>/steamapps/common/<game> -> <library>/steamapps/workshop/content/1142710/<item>/<pack>
    if (-not $State.GameRoot -or -not $Name) { return $null }
    $item='3848934392'
    $rel=Join-Path $State.ProjectRoot 'handoff/RELEASE.json'
    if (Test-Path -LiteralPath $rel) {
        try { $r=[IO.File]::ReadAllText($rel) | ConvertFrom-Json; if ($r.workshop_item) { $item=[string]$r.workshop_item } } catch {}
    }
    $steamapps=Split-Path -Parent (Split-Path -Parent $State.GameRoot)
    $candidate=Join-Path $steamapps ('workshop/content/1142710/'+$item+'/'+$Name)
    if (Test-Path -LiteralPath $candidate) { return $candidate }
    return $null
}
function Get-AWPackInfo($State) {
    $p=Join-Path $State.ProjectRoot 'src/campaign/active-project-pack.json'
    $result=@{ HashSource='project metadata; full pack hash NOT recomputed by watcher'; MetadataPath=$p }
    if (Test-Path -LiteralPath $p) {
        try {
            $m=[IO.File]::ReadAllText($p) | ConvertFrom-Json
            $result.Metadata=$m
            $pack=Join-Path (Join-Path $State.GameRoot 'data') $m.pack
            if (-not (Test-Path -LiteralPath $pack)) {
                # Test machine: the pack comes from Steam Workshop, not the data folder.
                $ws=Get-AWWorkshopPack $State $m.pack
                if ($ws) { $pack=$ws }
            }
            if (Test-Path -LiteralPath $pack) {
                $f=Get-Item -LiteralPath $pack
                $result.PackSource=$(if ($f.FullName -like '*\workshop\content\*') {'workshop'} else {'data'})
                $result.ObservedPath=$f.FullName; $result.ObservedBytes=$f.Length
                $result.ObservedModifiedUtc=$f.LastWriteTimeUtc.ToString('o')
                $result.SizeMatchesMetadata=($f.Length -eq $m.bytes)
            } else { $result.Warning='Operational pack not found in game data or Steam Workshop content' }
        } catch { $result.Warning=$_.Exception.Message }
    } else { $result.Warning='Project pack metadata is missing' }
    if (-not $result.ContainsKey('ObservedPath') -and $State.GameRoot) {
        $candidate=Join-Path $State.GameRoot 'data/mc_agents_of_the_moon_v74_lore_flag.pack'
        if (Test-Path -LiteralPath $candidate) {
            $f=Get-Item -LiteralPath $candidate
            $result.ObservedPack=$f.Name;$result.ObservedPath=$f.FullName
            $result.ObservedBytes=$f.Length;$result.ObservedModifiedUtc=$f.LastWriteTimeUtc.ToString('o')
        }
    }
    return $result
}
function Add-AWStatus($State,$Record) {
    $marker='AUTO-ID: '+$Record.Id
    $relative=$Record.Report.Substring($State.ProjectRoot.Length).TrimStart('\','/').Replace('\','/')
    $pack=Get-AWProperty $Record 'Pack';$meta=Get-AWProperty $pack 'Metadata'
    $hash=Get-AWProperty $meta 'sha256';$name=Get-AWProperty $meta 'pack'
    if (-not $name) {$name=Get-AWProperty $pack 'ObservedPack'}
    if (-not $name) {$name='UNKNOWN - pack file/metadata unavailable'}
    if (-not $hash) {$hash='UNKNOWN - metadata unavailable; file not hashed'}
    $testNote=Get-AWProperty $Record 'TestNote'
    $lines=@('',('=== AUTO TEST REPORT | '+$Record.Time+' ==='),$marker,
        ('Loai: '+$Record.Kind),('Phien test: '+$Record.SessionId),
        ('Trang thai: '+$Record.Status),('Ghi nhan: '+$Record.Message),
        ('Ghi chu thao tac (nguoi test): '+$testNote),
        ('Pack: '+$name),('SHA256 tham chieu tu metadata (watcher khong tu hash lai pack): '+$hash),
        ('Pack warning: '+(Get-AWProperty $pack 'Warning')),
        ('Bang chung: '+$relative),
        'Nguon tu dong: Aulorian Test Watcher. Chua phan tich nguyen nhan; khong tu danh dau bug da fix.',
        '=== END AUTO TEST REPORT ===','')
    $probe=@(Get-AWProperty (Get-AWProperty $Record 'Evidence') 'ProbeLines')
    if ($probe.Count -gt 0 -and $null -ne $probe[0]) {
        $excerpt=@('Ket qua probe Building Browser (doc tu script_log, chi doc, khong doi gameplay):')+@($probe | ForEach-Object {'| '+[string]$_})
        $lines=$lines[0..($lines.Count-3)]+$excerpt+@('=== END AUTO TEST REPORT ===','')
    }
    $block=Get-AWProperty (Get-AWProperty $Record 'Evidence') 'ErrorBlock'
    if ($block) {
        $excerpt=@('Log/call stack:')+@($block | Select-Object -First 32 | ForEach-Object {'| '+[string]$_})
        $lines=$lines[0..($lines.Count-3)]+$excerpt+@('=== END AUTO TEST REPORT ===','')
    }
    $text=$lines -join [Environment]::NewLine
    $mutex=[Threading.Mutex]::new($false,('Local\AulorianStatus-'+(Get-AWHash $State.StatusFile).Substring(0,24)))
    $held=$false
    try {
        try { $held=$mutex.WaitOne(1000) } catch [Threading.AbandonedMutexException] { $held=$true }
        if (-not $held) { return $false }
        $f=[IO.FileStream]::new($State.StatusFile,[IO.FileMode]::OpenOrCreate,[IO.FileAccess]::ReadWrite,[IO.FileShare]::Read)
        try {
            # This check makes journal retries idempotent after an interrupted append.
            $reader=[IO.StreamReader]::new($f,[Text.Encoding]::UTF8,$true,4096,$true)
            try { $existing=$reader.ReadToEnd() } finally { $reader.Dispose() }
            if ($existing.Contains($marker)) { return $true }
            $f.Seek(0,[IO.SeekOrigin]::End) | Out-Null
            $b=[Text.Encoding]::UTF8.GetBytes($text); $f.Write($b,0,$b.Length); $f.Flush($true)
        } finally { $f.Dispose() }
        return $true
    } catch { $State.LastError='Status append deferred: '+$_.Exception.Message; return $false }
    finally { if ($held) { $mutex.ReleaseMutex() }; $mutex.Dispose() }
}
function Flush-AWPending($State) {
    foreach ($r in @($State.Pending.ToArray())) {
        if (Add-AWStatus $State $r) { [void]$State.Pending.Remove($r) }
    }
    $path=Join-Path $State.Directory 'pending-status.json'
    Write-AWJson $path @($State.Pending.ToArray())
    if ($State.Pending.Count -eq 0 -and $State.LastError -like 'Status append deferred:*') {$State.LastError=''}
}
function Restore-AWPending($State) {
    $root=Join-Path $State.ProjectRoot 'reports/auto-bugs'
    foreach ($folder in @(Get-ChildItem -LiteralPath $root -Directory -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 20)) {
        $p=Join-Path $folder.FullName 'pending-status.json'
        if (-not (Test-Path -LiteralPath $p) -or $p -eq (Join-Path $State.Directory 'pending-status.json')) { continue }
        try {
            $records=@([IO.File]::ReadAllText($p) | ConvertFrom-Json)
            foreach ($r in $records) {
                if (-not $r) { continue }
                $record=@{};foreach ($property in $r.PSObject.Properties) { $record[$property.Name]=$property.Value }
                if (-not (Add-AWStatus $State $record)) { [void]$State.Pending.Add($record) }
            }
            Write-AWJson $p @()
        } catch {$State.LastError='Pending recovery: '+$_.Exception.Message}
    }
    Flush-AWPending $State
}
function Save-AWSnapshot($State,[string]$Folder,[bool]$IncludeDumps) {
    $inventory=[Collections.ArrayList]::new(); $total=0L; $i=0
    foreach ($file in @(Get-AWLogs $State)) {
        try {
            $limit=[Math]::Min(512KB,[Math]::Max(0,12MB-$total))
            if ($limit -le 0) { break }
            $target=Join-Path $Folder ('logs/'+$i+'-'+$file.Name);$i++
            [IO.Directory]::CreateDirectory((Split-Path -Parent $target)) | Out-Null
            $src=[IO.FileStream]::new($file.FullName,[IO.FileMode]::Open,[IO.FileAccess]::Read,([IO.FileShare]::ReadWrite -bor [IO.FileShare]::Delete))
            try {
                $count=[int][Math]::Min($src.Length,$limit);$src.Seek(-$count,[IO.SeekOrigin]::End) | Out-Null
                $buffer=New-Object byte[] $count; $read=0
                while ($read -lt $count) { $n=$src.Read($buffer,$read,$count-$read);if ($n -eq 0) { break };$read+=$n }
                if ($read -ne $count) { $buffer=$buffer[0..([Math]::Max(0,$read-1))] }
                [IO.File]::WriteAllBytes($target,$buffer);$total+=$read
                [void]$inventory.Add(@{Source=$file.FullName;TailBytes=$read;OriginalBytes=$file.Length;Copy=$target})
            } finally { $src.Dispose() }
        } catch { [void]$inventory.Add(@{Source=$file.FullName;Error=$_.Exception.Message}) }
    }
    if ($IncludeDumps) {
        foreach ($file in @(Get-AWDumpFiles $State)) {
            if ($file.LastWriteTime -lt $State.Started.AddSeconds(-2)) { continue }
            $entry=@{Source=$file.FullName;Bytes=$file.Length;Copied=$false}
            if ($file.Length -le $State.MaxDumpBytes -and $total+$file.Length -le $State.MaxSnapshotBytes) {
                try {
                    $target=Join-Path $Folder ('dumps/'+([guid]::NewGuid().ToString('N').Substring(0,8))+'-'+$file.Name)
                    [IO.Directory]::CreateDirectory((Split-Path -Parent $target)) | Out-Null
                    Copy-Item -LiteralPath $file.FullName -Destination $target -ErrorAction Stop
                    $entry.Copied=$true;$entry.Copy=$target;$total+=$file.Length
                } catch { $entry.Error=$_.Exception.Message }
            } else { $entry.Note='Over copy limit; original location retained' }
            [void]$inventory.Add($entry)
        }
    }
    if ($State.LauncherPath -and (Test-Path -LiteralPath $State.LauncherPath)) {
        try {
            $f=Get-Item -LiteralPath $State.LauncherPath
            if ($f.Length -le 2MB) {Copy-Item -LiteralPath $f.FullName -Destination (Join-Path $Folder 'launcher-moddata.dat') -ErrorAction Stop}
        } catch {[void]$inventory.Add(@{Source=$State.LauncherPath;Error=$_.Exception.Message})}
    }
    Write-AWJson (Join-Path $Folder 'inventory.json') @($inventory.ToArray())
}
function Write-AWIncident($State,$Session,[string]$Kind,[string]$Message,$Evidence,[datetime]$Now) {
    $id=$State.RunId+'-'+([guid]::NewGuid().ToString('N').Substring(0,12))
    $folder=Join-Path $State.Directory $id
    [IO.Directory]::CreateDirectory($folder) | Out-Null
    $sid=if ($Session) { $Session.Id } else { 'NO_MATCHING_GAME_SESSION' }
    $status=switch ($Kind) {
        'CONFIRMED_CRASH' { 'NEW - crash co bang chung Windows/dump; chua phan tich' }
        'LUA_ERROR' { 'NEW - loi script trong log; chua xac dinh mod gay ra, khong dong nghia native crash' }
        'GAME_HANG' { 'NEW - Windows ghi nhan game khong phan hoi; chua phan tich' }
        'GAME_EXIT_UNKNOWN' { 'OBSERVED - game da dong; chua ro nguyen nhan, khong tu ket luan crash' }
        'BROWSER_PROBE' { 'RESULT - so lieu runtime cua probe BROWSER-CARD-001; chua phai ket luan nguyen nhan, khong tu danh dau fix' }
        default { 'OBSERVED - thong tin phien test, khong phai ket luan bug' }
    }
    $record=@{Id=$id;Time=$Now.ToString('o');Kind=$Kind;SessionId=$sid;Status=$status;
        Message=$Message;TestNote=$State.TestNote;Evidence=$Evidence;Pack=(Get-AWPackInfo $State);Report=(Join-Path $folder 'report.json')}
    Write-AWJson $record.Report $record
    if ($Kind -in 'CONFIRMED_CRASH','LUA_ERROR','GAME_HANG','GAME_EXIT_UNKNOWN','MANUAL_SNAPSHOT','BROWSER_PROBE') {
        Save-AWSnapshot $State $folder ($Kind -eq 'CONFIRMED_CRASH')
    }
    [void]$State.Pending.Add($record);$State.Incidents++;$State.LastMessage=$Kind+': '+$Message
    Flush-AWPending $State
    return $record
}
function Save-AWSession($State,$Session) {
    Write-AWJson (Join-Path $State.Directory ('session-'+$Session.Id+'.json')) $Session
}
function Update-AWProcesses($State,[object[]]$Processes,[datetime]$Now) {
    $signature=(@($Processes | ForEach-Object { [string]$_.Id+'@'+$_.StartTime.ToUniversalTime().ToString('o') } | Sort-Object) -join ';')
    if ($signature) {
        if (-not $State.Current -or $State.Current.Closed -or $State.Current.Signature -ne $signature) {
            if ($State.Current -and -not $State.Current.Closed) { Close-AWSession $State $State.Current $Now }
            $start=($Processes | Sort-Object StartTime | Select-Object -First 1).StartTime
            $session=@{Id=([guid]::NewGuid().ToString('N').Substring(0,12));Signature=$signature;
                Started=$start;Observed=$Now;ExitObserved=$null;Closed=$false;Crash=$false;Hang=$false;
                LuaSeen=@{};LuaCount=0;LuaSuppressed=0;CrashReport='';Events=[Collections.ArrayList]::new()}
            [void]$State.Sessions.Add($session);$State.Current=$session
            [void](Write-AWIncident $State $session 'SESSION_STARTED' 'Da nhan phien Warhammer3; theo doi tu thoi diem nay.' @{Processes=$Processes} $Now)
            Save-AWSession $State $session
        }
        $State.Current.ExitObserved=$null
    } elseif ($State.Current -and -not $State.Current.Closed) {
        if (-not $State.Current.ExitObserved) { $State.Current.ExitObserved=$Now;Save-AWSession $State $State.Current }
        if (($Now-$State.Current.ExitObserved).TotalSeconds -ge $State.ExitGraceSeconds) { Close-AWSession $State $State.Current $Now }
    }
}
function Close-AWSession($State,$Session,[datetime]$Now) {
    if ($Session.Closed) { return }
    if (-not $Session.ExitObserved) { $Session.ExitObserved=$Now }
    foreach ($path in @($State.Readers.Keys)) {
        $reader=$State.Readers[$path]
        if ($reader.Pending) {Add-AWLogLine $State $path $reader.Pending $reader $Now;$reader.Pending=''}
        Flush-AWErrorBlock $State $path $reader $Now
    }
    Write-AWProbe $State 'Game dong truoc khi probe ghi dong END; ket qua co the thieu.' $Now
    $Session.Closed=$true
    $kind=if ($Session.Crash) { 'GAME_EXIT_AFTER_CRASH' } elseif ($Session.Hang) { 'GAME_EXIT_AFTER_HANG' } else { 'GAME_EXIT_UNKNOWN' }
    [void](Write-AWIncident $State $Session $kind ('Game da dong. Lua errors captured='+$Session.LuaCount+'; repeated/limited='+$Session.LuaSuppressed+'.') @{} $Now)
    Save-AWSession $State $Session
}
function Find-AWSession($State,[datetime]$Time) {
    for ($i=$State.Sessions.Count-1;$i -ge 0;$i--) {
        $s=$State.Sessions[$i]
        if ($Time -ge $s.Started.AddSeconds(-2) -and (-not $s.ExitObserved -or $Time -le $s.ExitObserved.AddSeconds(120))) { return $s }
    }
    return $null
}
function Add-AWWindowsEvent($State,$Event,[datetime]$Now) {
    if ($Event.TimeCreated -lt $State.Started.AddSeconds(-2)) { return }
    if ($Event.Message -notmatch '(?i)\bwarhammer3(?:\.exe)?\b') { return }
    $key=[string]$Event.RecordId
    if ($State.SeenEvents.ContainsKey($key)) { return };$State.SeenEvents[$key]=$true
    $kind=if ($Event.Id -eq 1000) { 'CONFIRMED_CRASH' } elseif ($Event.Id -eq 1002 -or $Event.Message -match '(?i)APPHANG') { 'GAME_HANG' } elseif ($Event.Id -eq 1001 -and $Event.Message -match '(?i)APPCRASH|BEX64|BEX\b|crash') { 'CONFIRMED_CRASH' } else { return }
    $session=Find-AWSession $State $Event.TimeCreated
    if ($session) {
        [void]$session.Events.Add($Event)
        if (($kind -eq 'CONFIRMED_CRASH' -and $session.Crash) -or ($kind -eq 'GAME_HANG' -and $session.Hang)) { Save-AWSession $State $session;return }
        if ($kind -eq 'CONFIRMED_CRASH') { $session.Crash=$true } else { $session.Hang=$true }
        Save-AWSession $State $session
    }
    $record=Write-AWIncident $State $session $kind ('Windows Application event '+$Event.Id+'; record '+$Event.RecordId+'.') $Event $Now
    if ($session -and $kind -eq 'CONFIRMED_CRASH') {$session.CrashReport=$record.Report;Save-AWSession $State $session}
}
function New-AWReader($File,[bool]$AtEnd) {
    $encoding=[Text.Encoding]::UTF8
    $f=[IO.FileStream]::new($File.FullName,[IO.FileMode]::Open,[IO.FileAccess]::Read,([IO.FileShare]::ReadWrite -bor [IO.FileShare]::Delete))
    try {
        $head=New-Object byte[] 64;$n=$f.Read($head,0,64)
        if ($n -ge 2 -and $head[0] -eq 255 -and $head[1] -eq 254) { $encoding=[Text.Encoding]::Unicode }
        elseif ($n -ge 2 -and $head[0] -eq 254 -and $head[1] -eq 255) { $encoding=[Text.Encoding]::BigEndianUnicode }
        $first=[Convert]::ToBase64String($head,0,$n)
        $tail=New-Object byte[] ([int][Math]::Min(256,$f.Length))
        $f.Seek(-$tail.Length,[IO.SeekOrigin]::End) | Out-Null
        $tailCount=$f.Read($tail,0,$tail.Length)
        $tailText=[Convert]::ToBase64String($tail,0,$tailCount)
    } finally { $f.Dispose() }
    return @{Offset=$(if ($AtEnd) { $File.Length } else { 0L });Creation=$File.CreationTimeUtc.Ticks;
        Modified=$File.LastWriteTimeUtc.Ticks;First=$first;Tail=$tailText;Decoder=$encoding.GetDecoder();Pending='';Context=[Collections.ArrayList]::new();ErrorBlock=[Collections.ArrayList]::new();BlockTime=$null}
}
function Initialize-AWReaders($State) {
    foreach ($file in @(Get-AWLogs $State)) {
        try { $State.Readers[$file.FullName]=New-AWReader $file $true } catch { $State.LastError=$_.Exception.Message }
    }
    foreach ($file in @(Get-AWDumpFiles $State)) { $State.SeenDumps[$file.FullName]=[string]$file.Length+'@'+$file.LastWriteTimeUtc.Ticks }
}
function Write-AWProbe($State,[string]$Message,[datetime]$Now) {
    if (-not $State.ContainsKey('ProbeLines') -or $State.ProbeLines.Count -eq 0) {return}
    $lines=@($State.ProbeLines.ToArray());$State.ProbeLines.Clear()
    if ($State.ProbeRecords -ge $State.MaxProbeRecords) {return}
    $State.ProbeRecords++
    $session=if ($State.Current -and -not $State.Current.Closed) {$State.Current} else {$null}
    [void](Write-AWIncident $State $session 'BROWSER_PROBE' $Message @{ProbeLines=$lines} $Now)
}
function Add-AWProbeLine($State,[string]$Text,[datetime]$Now) {
    if (-not $State.ContainsKey('ProbeLines')) {return}
    if ($State.ProbeLines.Count -lt $State.MaxProbeLines) {[void]$State.ProbeLines.Add($Text)}
    if ($Text -match '^END\b') {
        Write-AWProbe $State ('Building Browser probe ket thuc: '+$Text.Substring(0,[Math]::Min(300,$Text.Length))) $Now
    }
}
function Add-AWLogLine($State,[string]$Path,[string]$Line,$Reader,[datetime]$Now) {
    if ($Line -match '\[MC_BROWSER_PROBE\]\s?(.*)$') {Add-AWProbeLine $State $Matches[1].TrimEnd() $Now;return}
    [void]$Reader.Context.Add($Line);while ($Reader.Context.Count -gt 30) { $Reader.Context.RemoveAt(0) }
    if ($Line -match '^\s*SCRIPT ERROR,\s*timestamp') {
        Flush-AWErrorBlock $State $Path $Reader $Now
        [void]$Reader.ErrorBlock.Add($Line);$Reader.BlockTime=$Now;return
    }
    if ($Reader.ErrorBlock.Count -gt 0) {
        [void]$Reader.ErrorBlock.Add($Line);$Reader.BlockTime=$Now
        if ($Line -match '^\*{5,}\s*$' -or $Reader.ErrorBlock.Count -ge 64) {Flush-AWErrorBlock $State $Path $Reader $Now}
        return
    }
    if ($Line -notmatch '(?i)(SCRIPT[ _]ERROR|LUA ERROR|attempt to (call|index|perform|compare)|\.lua:\d+:.*(error|nil value)|\[MC_QA_STATE_ERROR\])') { return }
    Write-AWLuaError $State $Path $Line @($Reader.Context.ToArray()) $Now
}
function Flush-AWErrorBlock($State,[string]$Path,$Reader,[datetime]$Now) {
    if ($Reader.ErrorBlock.Count -eq 0) {return}
    $block=@($Reader.ErrorBlock.ToArray());$Reader.ErrorBlock.Clear();$Reader.BlockTime=$null
    $summary=@($block | Where-Object {$_ -match '^\s*ERROR:'} | Select-Object -First 1)
    $line=if ($summary.Count) {[string]$summary[0]} else {[string]$block[0]}
    Write-AWLuaError $State $Path $line $block $Now
}
function Write-AWLuaError($State,[string]$Path,[string]$Line,[object[]]$Block,[datetime]$Now) {
    $session=$State.Current
    if (-not $session -or $session.Closed) { return }
    $normalized=($Line -replace '0x[0-9A-Fa-f]+','0xADDR' -replace '\([0-9A-Fa-f]{8,}\)','(ADDR)' -replace '<[\d.]+s>','<TIME>' -replace '^\s*\[?\d{1,2}:\d{2}:\d{2}[^ ]*\]?\s*','')
    $key=Get-AWHash ($Path+'|'+$normalized)
    if ($session.LuaSeen.ContainsKey($key) -or $session.LuaCount -ge $State.MaxLuaIncidents) { $session.LuaSuppressed++;return }
    [void](Write-AWIncident $State $session 'LUA_ERROR' ($Line.Substring(0,[Math]::Min(800,$Line.Length))) @{Path=$Path;Line=$Line;ErrorBlock=$Block;Fingerprint=$key} $Now)
    $session.LuaSeen[$key]=$true;$session.LuaCount++
    Save-AWSession $State $session
}
function Read-AWLogs($State,[datetime]$Now) {
    foreach ($file in @(Get-AWLogs $State)) {
        try {
            $key=$file.FullName
            if (-not $State.Readers.ContainsKey($key)) { $State.Readers[$key]=New-AWReader $file $false }
            $r=$State.Readers[$key]
            $rewrite=$false
            if ($file.Length -eq $r.Offset -and $file.LastWriteTimeUtc.Ticks -ne $r.Modified) {
                $probe=New-AWReader $file $false
                $rewrite=($probe.Tail -ne $r.Tail)
            }
            if ($file.Length -lt $r.Offset -or $file.CreationTimeUtc.Ticks -ne $r.Creation -or $rewrite) {
                $r=New-AWReader $file $false;$State.Readers[$key]=$r
            }
            $f=[IO.FileStream]::new($key,[IO.FileMode]::Open,[IO.FileAccess]::Read,([IO.FileShare]::ReadWrite -bor [IO.FileShare]::Delete))
            try {
                $f.Seek($r.Offset,[IO.SeekOrigin]::Begin) | Out-Null
                $buffer=New-Object byte[] 262144;$n=$f.Read($buffer,0,$buffer.Length)
                $r.Offset+=$n;$r.Modified=$file.LastWriteTimeUtc.Ticks
                if ($n -eq 0) {
                    if ($r.BlockTime -and ($Now-$r.BlockTime).TotalSeconds -ge 2) {Flush-AWErrorBlock $State $key $r $Now}
                    continue
                }
                $previous=[Convert]::FromBase64String($r.Tail)
                $combined=New-Object byte[] ($previous.Length+$n)
                [Array]::Copy($previous,0,$combined,0,$previous.Length);[Array]::Copy($buffer,0,$combined,$previous.Length,$n)
                $tailCount=[Math]::Min(256,$combined.Length)
                $r.Tail=[Convert]::ToBase64String($combined,$combined.Length-$tailCount,$tailCount)
                $chars=New-Object char[] ($n+4);$count=$r.Decoder.GetChars($buffer,0,$n,$chars,0,$false)
                $text=$r.Pending+[string]::new($chars,0,$count);$parts=$text.Split([char]10)
                for ($i=0;$i -lt $parts.Length-1;$i++) { Add-AWLogLine $State $key $parts[$i].TrimEnd([char]13) $r $Now }
                $r.Pending=$parts[$parts.Length-1]
                if ($r.Pending.Length -gt 65536) { Add-AWLogLine $State $key $r.Pending.Substring(0,65536) $r $Now;$r.Pending='' }
            } finally { $f.Dispose() }
        } catch { $State.LastError='Log read: '+$_.Exception.Message }
    }
}
function Get-AWDumpFiles($State) {
    $result=@()
    foreach ($root in @((Join-Path $State.ProfileRoot 'crash_report'),$State.DumpRoot)) {
        if ($root -and (Test-Path -LiteralPath $root)) { $result+=@(Get-ChildItem -LiteralPath $root -File -Recurse -ErrorAction SilentlyContinue | Where-Object { $_.Extension -in '.dmp','.mdmp' -and ($root -ne $State.DumpRoot -or $_.Name -match '(?i)warhammer3') } | Select-Object -First 100) }
    }
    if ($State.GameRoot -and (Test-Path -LiteralPath $State.GameRoot)) { $result+=@(Get-ChildItem -LiteralPath $State.GameRoot -File -ErrorAction SilentlyContinue | Where-Object { $_.Extension -in '.dmp','.mdmp' }) }
    return @($result | Sort-Object FullName -Unique)
}
function Read-AWDumps($State,[datetime]$Now) {
    foreach ($file in @(Get-AWDumpFiles $State)) {
        $key=[string]$file.Length+'@'+$file.LastWriteTimeUtc.Ticks
        if ($State.SeenDumps.ContainsKey($file.FullName) -and $State.SeenDumps[$file.FullName] -eq $key) { continue }
        if ($file.Length -lt 32 -or $file.LastWriteTime -lt $State.Started.AddSeconds(-2)) { continue }
        try {
            # Refuse a file still held open for writing; retry on the next tick.
            $f=[IO.FileStream]::new($file.FullName,[IO.FileMode]::Open,[IO.FileAccess]::Read,[IO.FileShare]::Read)
            try { $b=New-Object byte[] 4;[void]$f.Read($b,0,4) } finally { $f.Dispose() }
            if ([Text.Encoding]::ASCII.GetString($b) -ne 'MDMP') { continue }
            $State.SeenDumps[$file.FullName]=$key
            $s=Find-AWSession $State $file.LastWriteTime
            if ($s -and $s.Crash) {
                if ($s.CrashReport) {
                    $folder=Split-Path -Parent $s.CrashReport
                    $entry=@{Source=$file.FullName;Bytes=$file.Length;Copied=$false;LateDump=$true}
                    $used=(Get-ChildItem -LiteralPath $folder -File -Recurse | Measure-Object Length -Sum).Sum
                    if ($file.Length -le $State.MaxDumpBytes -and $used+$file.Length -le $State.MaxSnapshotBytes) {
                        $target=Join-Path $folder ('dumps/'+(Get-AWHash $file.FullName).Substring(0,12)+'-'+$file.Name)
                        [IO.Directory]::CreateDirectory((Split-Path -Parent $target)) | Out-Null
                        Copy-Item -LiteralPath $file.FullName -Destination $target -Force -ErrorAction Stop
                        $entry.Copied=$true;$entry.Copy=$target
                    }
                    Write-AWJson (Join-Path $folder ('late-dump-'+(Get-AWHash $file.FullName).Substring(0,12)+'.json')) $entry
                }
                continue
            }
            if ($s) { $s.Crash=$true;Save-AWSession $State $s }
            $record=Write-AWIncident $State $s 'CONFIRMED_CRASH' 'Phat hien file minidump moi (MDMP); chua phan tich nguyen nhan.' @{DumpPath=$file.FullName;Bytes=$file.Length} $Now
            if ($s) {$s.CrashReport=$record.Report;Save-AWSession $State $s}
        } catch { $State.LastError='Dump read: '+$_.Exception.Message }
    }
}
function Stop-AWState($State,[datetime]$Now=[datetime]::Now) {
    if ($State.Stopped) { return };$State.Stopped=$true
    foreach ($path in @($State.Readers.Keys)) {Flush-AWErrorBlock $State $path $State.Readers[$path] $Now}
    Write-AWProbe $State 'Watcher dung truoc khi probe ghi dong END; ket qua co the thieu.' $Now
    if ($State.Current -and -not $State.Current.Closed) {
        [void](Write-AWIncident $State $State.Current 'WATCHER_STOPPED' 'Da dung watcher; khong ket luan game da thoat/crash, khong ghi PASS.' @{} $Now)
        Save-AWSession $State $State.Current
    }
    Flush-AWPending $State
    Write-AWJson (Join-Path $State.Directory 'runtime-state.json') @{LastTick=$Now.ToString('o');LastMessage=$State.LastMessage;LastError=$State.LastError;Incidents=$State.Incidents;PendingStatus=$State.Pending.Count;Stopped=$true}
}
Export-ModuleMember -Function *-AW*
