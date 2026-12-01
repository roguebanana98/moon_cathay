[CmdletBinding()]
param([string]$GameRoot,[string]$ProjectRoot,
      [switch]$Headless,[int]$StopAfterSeconds=0,[switch]$NoErrorDialog)
$ErrorActionPreference='Stop'
if (-not $ProjectRoot) { $ProjectRoot=Split-Path -Parent $PSScriptRoot }
Import-Module (Join-Path $PSScriptRoot 'AulorianWatcher.Core.psm1') -Force -DisableNameChecking

function Find-GameRoot {
    if ($GameRoot) { return [IO.Path]::GetFullPath($GameRoot) }
    $local=Join-Path $ProjectRoot 'config/aulorian-watch.local.json'
    if (Test-Path -LiteralPath $local) {
        $config=[IO.File]::ReadAllText($local) | ConvertFrom-Json
        if ($config.GameRoot -and (Test-Path -LiteralPath (Join-Path $config.GameRoot 'Warhammer3.exe'))) { return $config.GameRoot }
    }
    $meta=Join-Path $ProjectRoot 'src/campaign/active-project-pack.json'
    if (Test-Path -LiteralPath $meta) {
        $m=[IO.File]::ReadAllText($meta) | ConvertFrom-Json
        $candidate=Split-Path -Parent (Split-Path -Parent $m.path)
        if (Test-Path -LiteralPath (Join-Path $candidate 'Warhammer3.exe')) { return $candidate }
    }
    $libraries=@()
    foreach ($key in @('HKCU:\Software\Valve\Steam','HKLM:\SOFTWARE\WOW6432Node\Valve\Steam')) {
        $value=Get-ItemProperty -LiteralPath $key -ErrorAction SilentlyContinue
        if ($value) {
            foreach ($name in @('SteamPath','InstallPath')) {
                if ($value.PSObject.Properties[$name] -and $value.$name) { $libraries+=$value.$name }
            }
        }
    }
    foreach ($library in @($libraries)) {
        $vdf=Join-Path $library 'steamapps/libraryfolders.vdf'
        if (Test-Path -LiteralPath $vdf) {
            foreach ($match in [regex]::Matches([IO.File]::ReadAllText($vdf),'"path"\s*"([^"]+)"')) { $libraries+=$match.Groups[1].Value.Replace('\\','\') }
        }
    }
    foreach ($library in @($libraries | Select-Object -Unique)) {
        $candidate=Join-Path $library 'steamapps/common/Total War WARHAMMER III'
        if (Test-Path -LiteralPath (Join-Path $candidate 'Warhammer3.exe')) { return $candidate }
    }
    throw 'Game folder not found. Run with -GameRoot "path to Total War WARHAMMER III". See docs/AULORIAN-TEST-WATCHER.md.'
}

$script:aw=$null;$script:timer=$null;$script:tray=$null;$script:form=$null;$script:allowClose=$false
$lock=[Threading.Mutex]::new($false,('Local\AulorianWatcher-'+(Get-AWHash ([IO.Path]::GetFullPath($ProjectRoot))).Substring(0,24)))
$held=$false
try {
    try { $held=$lock.WaitOne(0) } catch [Threading.AbandonedMutexException] { $held=$true }
    if (-not $held) { throw 'Aulorian Test Watcher is already running for this project. Open it from the system tray.' }
    $resolved=Find-GameRoot
    if (-not (Test-Path -LiteralPath (Join-Path $resolved 'Warhammer3.exe'))) { throw 'GameRoot must contain Warhammer3.exe.' }
    $script:aw=New-AWState -ProjectRoot $ProjectRoot -GameRoot $resolved -ProfileRoot (Join-Path $env:APPDATA 'The Creative Assembly/Warhammer3') -DumpRoot (Join-Path $env:LOCALAPPDATA 'CrashDumps')
    $script:aw.LauncherPath=Join-Path $env:APPDATA 'The Creative Assembly/Launcher/20190104-moddata.dat'
    Initialize-AWReaders $script:aw
    Restore-AWPending $script:aw
    Write-AWJson (Join-Path $script:aw.Directory 'watcher.json') @{RunId=$script:aw.RunId;Started=$script:aw.Started;GameRoot=$resolved;ProjectRoot=$ProjectRoot;Pack=(Get-AWPackInfo $script:aw)}
    $script:lastEvents=$script:aw.Started.AddSeconds(-2)
    $script:lastSystemPoll=[datetime]::MinValue
    function Invoke-WatcherTick {
        $now=[datetime]::Now
        $processes=@(Get-Process -Name Warhammer3 -ErrorAction SilentlyContinue | ForEach-Object {
            try { [pscustomobject]@{Id=$_.Id;StartTime=$_.StartTime} } catch {}
        })
        Update-AWProcesses $script:aw $processes $now
        Read-AWLogs $script:aw $now
        if (($now-$script:lastSystemPoll).TotalSeconds -ge 5) {
            $events=@(Get-WinEvent -FilterHashtable @{LogName='Application';Id=1000,1001,1002;StartTime=$script:lastEvents} -MaxEvents 200 -ErrorAction SilentlyContinue)
            foreach ($event in @($events | Sort-Object RecordId)) {
                Add-AWWindowsEvent $script:aw ([pscustomobject]@{Id=$event.Id;RecordId=$event.RecordId;TimeCreated=$event.TimeCreated;Message=$event.Message;Xml=$event.ToXml()}) $now
            }
            # Small overlap allows delayed delivery; RecordId dedup prevents repeats.
            $script:lastEvents=$now.AddSeconds(-30);$script:lastSystemPoll=$now
            Read-AWDumps $script:aw $now
        }
        Flush-AWPending $script:aw
        Write-AWJson (Join-Path $script:aw.Directory 'runtime-state.json') @{LastTick=$now.ToString('o');LastMessage=$script:aw.LastMessage;LastError=$script:aw.LastError;Incidents=$script:aw.Incidents;PendingStatus=$script:aw.Pending.Count;Processes=$processes;Stopped=$false}
        if ($script:form) {
            $running=($script:aw.Current -and -not $script:aw.Current.Closed -and -not $script:aw.Current.ExitObserved)
            $script:statusLabel.Text=$(if ($running) { 'DANG THEO DOI GAME' } else { 'DANG CHO GAME / BANG CHUNG LOI' })+"`r`n"+$script:aw.LastMessage+"`r`nReports: "+$script:aw.Incidents+' | Pending TXT: '+$script:aw.Pending.Count+"`r`n"+$script:aw.LastError
            if ($StopAfterSeconds -gt 0 -and ($now-$script:aw.Started).TotalSeconds -ge $StopAfterSeconds) { $script:allowClose=$true;$script:form.Close() }
        }
    }
    if ($Headless) {
        do {
            Invoke-WatcherTick
            if ($StopAfterSeconds -gt 0 -and ([datetime]::Now-$script:aw.Started).TotalSeconds -ge $StopAfterSeconds) { break }
            Start-Sleep -Seconds 2
        } while ($true)
    } else {
        Add-Type -AssemblyName System.Windows.Forms
        Add-Type -AssemblyName System.Drawing
        [Windows.Forms.Application]::EnableVisualStyles()
        $script:form=[Windows.Forms.Form]::new();$script:form.Text='Aulorian Test Watcher';$script:form.Size=[Drawing.Size]::new(660,385);$script:form.StartPosition='CenterScreen'
        $script:statusLabel=[Windows.Forms.Label]::new();$script:statusLabel.Location=[Drawing.Point]::new(16,16);$script:statusLabel.Size=[Drawing.Size]::new(610,145);$script:statusLabel.Text='Dang bat dau theo doi...';$script:form.Controls.Add($script:statusLabel)
        $note=[Windows.Forms.Label]::new();$note.Text='Mo game va test binh thuong. Dong cua so (X) de an xuong khay he thong.';$note.Location=[Drawing.Point]::new(16,166);$note.AutoSize=$true;$script:form.Controls.Add($note)
        $hint=[Windows.Forms.Label]::new();$hint.Text='Ghi chu thao tac dang test (tuy chon):';$hint.Location=[Drawing.Point]::new(16,195);$hint.AutoSize=$true;$script:form.Controls.Add($hint)
        $noteBox=[Windows.Forms.TextBox]::new();$noteBox.Location=[Drawing.Point]::new(16,217);$noteBox.Size=[Drawing.Size]::new(590,25);$noteBox.MaxLength=1000;$noteBox.Add_TextChanged({$script:aw.TestNote=$this.Text});$script:form.Controls.Add($noteBox)
        $buttons=@(@('Mo bug status',16),@('Mo bang chung',166),@('Ghi moc test',316),@('Dung theo doi',466))
        foreach ($item in $buttons) {
            $b=[Windows.Forms.Button]::new();$b.Text=$item[0];$b.Location=[Drawing.Point]::new($item[1],263);$b.Size=[Drawing.Size]::new(140,35);$script:form.Controls.Add($b)
            switch ($item[0]) {
                'Mo bug status' { $b.Add_Click({ Start-Process notepad.exe -ArgumentList ('"'+$script:aw.StatusFile+'"') -WindowStyle Normal }) }
                'Mo bang chung' { $b.Add_Click({ Start-Process explorer.exe -ArgumentList ('"'+$script:aw.Directory+'"') }) }
                'Ghi moc test' { $b.Add_Click({ [void](Write-AWIncident $script:aw $script:aw.Current 'MANUAL_SNAPSHOT' 'Nguoi dung bam Ghi moc test; day khong phai bao cao crash.' @{} ([datetime]::Now)) }) }
                'Dung theo doi' { $b.Add_Click({ $script:allowClose=$true;$script:form.Close() }) }
            }
        }
        $script:tray=[Windows.Forms.NotifyIcon]::new();$script:tray.Icon=[Drawing.SystemIcons]::Information;$script:tray.Text='Aulorian Test Watcher';$script:tray.Visible=$true
        $menu=[Windows.Forms.ContextMenuStrip]::new();$show=$menu.Items.Add('Mo cua so');$show.Add_Click({$script:form.Show();$script:form.Activate()})
        $stop=$menu.Items.Add('Dung theo doi');$stop.Add_Click({$script:allowClose=$true;$script:form.Close()});$script:tray.ContextMenuStrip=$menu
        $script:tray.Add_DoubleClick({$script:form.Show();$script:form.Activate()})
        $script:form.Add_FormClosing({param($sender,$e) if (-not $script:allowClose) {$e.Cancel=$true;$script:form.Hide()}})
        $script:timer=[Windows.Forms.Timer]::new();$script:timer.Interval=2000
        $script:timer.Add_Tick({try {Invoke-WatcherTick} catch {$script:aw.LastError=$_.Exception.Message;$script:statusLabel.Text='Watcher error (game untouched): '+$_.Exception.Message}})
        Invoke-WatcherTick;$script:timer.Start();[Windows.Forms.Application]::Run($script:form)
    }
} catch {
    if (-not $Headless -and -not $NoErrorDialog) { Add-Type -AssemblyName System.Windows.Forms;[Windows.Forms.MessageBox]::Show($_.Exception.Message,'Aulorian Test Watcher') | Out-Null }
    throw
} finally {
    if ($script:timer) {$script:timer.Stop();$script:timer.Dispose()}
    if ($script:aw) {Stop-AWState $script:aw}
    if ($script:tray) {$script:tray.Visible=$false;$script:tray.Dispose()}
    if ($script:form) {$script:form.Dispose()}
    if ($held) {$lock.ReleaseMutex()};$lock.Dispose()
}
