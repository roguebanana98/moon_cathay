Set-StrictMode -Version 2
# Shared helpers for the two-machine loop:
# machine 1 fixes and publishes, machine 2 tests and reports.
# Plain ASCII messages for Windows PowerShell 5.1.

Import-Module (Join-Path $PSScriptRoot 'AulorianWatcher.Core.psm1') -DisableNameChecking

$script:WorkshopApp='1142710'

function Read-HOJson([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path)) {return $null}
    return ([IO.File]::ReadAllText($Path) | ConvertFrom-Json)
}
function Write-HOJson([string]$Path,$Value) {
    $parent=Split-Path -Parent $Path
    [IO.Directory]::CreateDirectory($parent) | Out-Null
    [IO.File]::WriteAllText($Path,(($Value | ConvertTo-Json -Depth 12) -replace "`r`n","`n")+"`n",[Text.UTF8Encoding]::new($false))
}
function ConvertTo-HODate($Value) {
    # Culture-independent: accepts a DateTime or ISO-8601 text from JSON.
    if ($Value -is [datetime]) {return $Value}
    return [datetimeoffset]::Parse([string]$Value,[Globalization.CultureInfo]::InvariantCulture).UtcDateTime.ToLocalTime()
}
function Get-HOProject([string]$ProjectRoot) {
    if (-not $ProjectRoot) {$ProjectRoot=Split-Path -Parent $PSScriptRoot}
    $root=[IO.Path]::GetFullPath($ProjectRoot)
    return @{Root=$root;Status=(Join-Path $root 'AULORIAN_BUG_STATUS.txt');Release=(Join-Path $root 'handoff/RELEASE.json');
        Fixes=(Join-Path $root 'handoff/FIXES.md');Next=(Join-Path $root 'handoff/next-release.json');
        Local=(Join-Path $root 'config/test-cycle.local.json');Meta=(Join-Path $root 'src/campaign/active-project-pack.json')}
}
function Get-HOSteamLibraries {
    $libraries=@()
    foreach ($key in @('HKCU:\Software\Valve\Steam','HKLM:\SOFTWARE\WOW6432Node\Valve\Steam')) {
        $value=Get-ItemProperty -LiteralPath $key -ErrorAction SilentlyContinue
        if ($value) { foreach ($name in @('SteamPath','InstallPath')) { if ($value.PSObject.Properties[$name] -and $value.$name) {$libraries+=$value.$name} } }
    }
    foreach ($library in @($libraries)) {
        $vdf=Join-Path $library 'steamapps/libraryfolders.vdf'
        if (Test-Path -LiteralPath $vdf) {
            foreach ($m in [regex]::Matches([IO.File]::ReadAllText($vdf),'"path"\s*"([^"]+)"')) {$libraries+=$m.Groups[1].Value.Replace('\\','\')}
        }
    }
    return @($libraries | Select-Object -Unique)
}
function Find-HOGameRoot($Project,[string]$GameRoot) {
    if ($GameRoot) {return [IO.Path]::GetFullPath($GameRoot)}
    $local=Join-Path $Project.Root 'config/aulorian-watch.local.json'
    $c=Read-HOJson $local
    if ($c -and $c.PSObject.Properties['GameRoot'] -and $c.GameRoot -and (Test-Path -LiteralPath (Join-Path $c.GameRoot 'Warhammer3.exe'))) {return $c.GameRoot}
    foreach ($library in Get-HOSteamLibraries) {
        $candidate=Join-Path $library 'steamapps/common/Total War WARHAMMER III'
        if (Test-Path -LiteralPath (Join-Path $candidate 'Warhammer3.exe')) {return $candidate}
    }
    throw 'Khong tim thay thu muc game. Chay lai voi -GameRoot "duong dan Total War WARHAMMER III".'
}
function Get-HOWorkshopPack([string]$GameRoot,[string]$Item,[string]$PackName,[string]$WorkshopRoot) {
    if (-not $WorkshopRoot) {
        $steamapps=Split-Path -Parent (Split-Path -Parent $GameRoot)
        $WorkshopRoot=Join-Path $steamapps ('workshop/content/'+$script:WorkshopApp)
    }
    return (Join-Path (Join-Path $WorkshopRoot $Item) $PackName)
}
function Get-HOFileSha([string]$Path,$Project) {
    # Cache by path+size+mtime so a 3.4 GB pack is hashed once per Steam download.
    $f=Get-Item -LiteralPath $Path
    $key=$f.FullName+'|'+$f.Length+'|'+$f.LastWriteTimeUtc.Ticks
    $cache=@{}
    $local=Read-HOJson $Project.Local
    if ($local -and $local.PSObject.Properties['ShaCache']) { foreach ($p in $local.ShaCache.PSObject.Properties) {$cache[$p.Name]=$p.Value} }
    if ($cache.ContainsKey($key)) {return @{Sha256=$cache[$key];Cached=$true;Bytes=$f.Length}}
    $sha=(Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
    $cache=@{$key=$sha}
    Set-HOLocal $Project @{ShaCache=$cache}
    return @{Sha256=$sha;Cached=$false;Bytes=$f.Length}
}
function Set-HOLocal($Project,[hashtable]$Values) {
    $state=@{}
    $local=Read-HOJson $Project.Local
    if ($local) { foreach ($p in $local.PSObject.Properties) {$state[$p.Name]=$p.Value} }
    foreach ($k in $Values.Keys) {$state[$k]=$Values[$k]}
    Write-HOJson $Project.Local $state
}
function Get-HOLauncherEntry([string]$LauncherPath,[string]$PackName) {
    if (-not $LauncherPath -or -not (Test-Path -LiteralPath $LauncherPath)) {return $null}
    try { $list=[IO.File]::ReadAllText($LauncherPath) | ConvertFrom-Json } catch {return $null}
    foreach ($e in @($list)) { if ([string]$e.uuid -eq $PackName.ToLowerInvariant() -or [string]$e.uuid -eq $PackName) {return $e} }
    return $null
}
function Add-HOStatus($Project,[string[]]$Lines) {
    # Same mutex as the watcher, so the two never interleave appends.
    $text=[Environment]::NewLine+($Lines -join [Environment]::NewLine)+[Environment]::NewLine
    $mutex=[Threading.Mutex]::new($false,('Local\AulorianStatus-'+(Get-AWHash $Project.Status).Substring(0,24)))
    $held=$false
    try {
        try {$held=$mutex.WaitOne(15000)} catch [Threading.AbandonedMutexException] {$held=$true}
        if (-not $held) {throw 'AULORIAN_BUG_STATUS.txt dang bi khoa; thu lai.'}
        [IO.File]::AppendAllText($Project.Status,$text,[Text.UTF8Encoding]::new($false))
    } finally { if ($held) {$mutex.ReleaseMutex()};$mutex.Dispose() }
}
function Get-HOAutoIdsSince($Project,[string]$Marker) {
    if (-not (Test-Path -LiteralPath $Project.Status)) {return @()}
    $text=[IO.File]::ReadAllText($Project.Status)
    $at=$text.LastIndexOf($Marker)
    if ($at -lt 0) {return @()}
    $tail=$text.Substring($at)
    $result=@()
    $blocks=[regex]::Matches($tail,'(?s)=== AUTO TEST REPORT \| [^\r\n]*===\s*\r?\nAUTO-ID: (\S+)\s*\r?\nLoai: ([^\r\n]*)\r?\n.*?Ghi nhan: ([^\r\n]*)')
    foreach ($m in $blocks) {$result+=[pscustomobject]@{Id=$m.Groups[1].Value;Kind=$m.Groups[2].Value.Trim();Message=$m.Groups[3].Value.Trim()}}
    return $result
}
function Get-HOTestCycles($Project) {
    # Returns each machine-2 cycle with its START/END blocks and the auto reports between them.
    if (-not (Test-Path -LiteralPath $Project.Status)) {return @()}
    $text=[IO.File]::ReadAllText($Project.Status)
    $cycles=@()
    foreach ($m in [regex]::Matches($text,'=== TEST CYCLE START \| ([^ ]+) \| release ([^ ]+) ===')) {
        $id=$m.Groups[1].Value;$release=$m.Groups[2].Value
        $endMarker='=== TEST CYCLE END | '+$id+' '
        $endAt=$text.IndexOf($endMarker,$m.Index)
        $stop=if ($endAt -ge 0) { $text.IndexOf('=== END TEST CYCLE ===',$endAt) } else { -1 }
        $stop=if ($stop -ge 0) {$stop+'=== END TEST CYCLE ==='.Length} else {$text.Length}
        $body=$text.Substring($m.Index,$stop-$m.Index)
        $cycles+=[pscustomobject]@{Id=$id;Release=$release;Finished=($endAt -ge 0);Text=$body;
            Verdicts=@([regex]::Matches($body,'(?m)^\[(PASS|FAIL|SKIP)\] ([^\r\n]*)') | ForEach-Object {$_.Value})}
    }
    return $cycles
}
function Invoke-HOGit($Project,[string[]]$Arguments,[switch]$AllowFail,[string[]]$Config=@()) {
    $all=@('-C',$Project.Root)
    foreach ($c in $Config) {$all+=@('-c',$c)}
    $all+=$Arguments
    # PS 5.1 turns native stderr into errors under 'Stop'; git writes warnings there.
    $ErrorActionPreference='Continue'
    $out=& git @all 2>&1
    $code=$LASTEXITCODE
    if ($code -ne 0 -and -not $AllowFail) {throw ('git '+($Arguments -join ' ')+' failed: '+(($out | Out-String).Trim()))}
    return @{Code=$code;Output=(($out | ForEach-Object {[string]$_}) -join "`n")}
}
function Get-HOGhCredentialConfig {
    # Uses the GitHub CLI login for one git command; never changes saved credentials.
    $gh=Get-Command gh -ErrorAction SilentlyContinue
    if (-not $gh) {return @()}
    $ErrorActionPreference='Continue'
    $login=(& gh api user --jq .login 2>$null)
    if ($LASTEXITCODE -ne 0 -or -not $login) {return @()}
    return @('credential.helper=','credential.helper=!gh auth git-credential',('credential.username='+[string]$login).Trim())
}
function Sync-HOGit($Project,[string]$Message,[string[]]$Paths,[string[]]$ForcePaths=@(),[switch]$UseGhCredential) {
    foreach ($p in $Paths) { [void](Invoke-HOGit $Project @('add','--',$p)) }
    foreach ($p in $ForcePaths) { [void](Invoke-HOGit $Project @('add','-f','--',$p)) }
    $staged=Invoke-HOGit $Project @('diff','--cached','--quiet') -AllowFail
    if ($staged.Code -ne 0) { [void](Invoke-HOGit $Project @('commit','-q','-m',$Message)) }
    $cred=if ($UseGhCredential) {Get-HOGhCredentialConfig} else {@()}
    $pull=Invoke-HOGit $Project @('pull','--no-rebase','--no-edit','-q') -AllowFail -Config $cred
    if ($pull.Code -ne 0) {return @{Pushed=$false;Error=('git pull loi: '+$pull.Output)}}
    $push=Invoke-HOGit $Project @('push','-q') -AllowFail -Config $cred
    if ($push.Code -ne 0) {return @{Pushed=$false;Error=('git push loi: '+$push.Output)}}
    return @{Pushed=$true;Error=''}
}
Export-ModuleMember -Function *-HO*
