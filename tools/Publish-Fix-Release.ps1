[CmdletBinding()]
param([string]$ProjectRoot,[string]$PackPath,[switch]$NoPush,[switch]$UseGhCredential)
# MAY 1 (fix): turn handoff/next-release.json + the matching "## <release>" section of
# handoff/FIXES.md into handoff/RELEASE.json, record it in the bug status file and push.
# The Workshop upload itself is done afterwards in the CA Launcher, then
# Confirm-Workshop-Release.ps1 checks Steam and marks the release CONFIRMED.
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'Aulorian.Handoff.psm1') -Force -DisableNameChecking
$P=Get-HOProject $ProjectRoot
$N=Read-HOJson $P.Next
if (-not $N) {throw 'Thieu handoff/next-release.json (release, fixes, checklist).'}
foreach ($k in 'release','fixes','checklist') {if (-not $N.PSObject.Properties[$k] -or -not $N.$k) {throw ('next-release.json thieu truong '+$k)}}
foreach ($c in @($N.checklist)) {foreach ($k in 'id','steps','expect') {if (-not $c.PSObject.Properties[$k] -or -not $c.$k) {throw ('Muc checklist thieu '+$k)}}}
$fixes=if (Test-Path -LiteralPath $P.Fixes) {[IO.File]::ReadAllText($P.Fixes)} else {''}
if ($fixes -notmatch ('(?m)^## '+[regex]::Escape($N.release)+'\b')) {throw ('handoff/FIXES.md chua co muc "## '+$N.release+'" mo ta sua gi, o dau, nhu the nao.')}
$old=Read-HOJson $P.Release
if ($old -and $old.release -eq $N.release) {throw ('Ban '+$N.release+' da phat hanh. Dat ten ban moi.')}
$M=Read-HOJson $P.Meta
if (-not $PackPath) {$PackPath=$M.path}
if (-not (Test-Path -LiteralPath $PackPath)) {throw ('Khong thay pack: '+$PackPath)}
Write-Output ('Dang kiem SHA256: '+$PackPath)
$h=Get-HOFileSha $PackPath $P
if ($h.Sha256 -ne $M.sha256) {throw ('Pack thuc te '+$h.Sha256+' khac metadata '+$M.sha256+'. Cap nhat src/campaign/active-project-pack.json truoc.')}
$preview=[IO.Path]::ChangeExtension($PackPath,'.png')
$previewBytes=if (Test-Path -LiteralPath $preview) {(Get-Item -LiteralPath $preview).Length} else {0}
$item=if ($N.PSObject.Properties['workshop_item'] -and $N.workshop_item) {[string]$N.workshop_item} elseif ($old) {[string]$old.workshop_item} else {'3848934392'}
$now=[datetime]::UtcNow
$release=[ordered]@{release=$N.release;created_utc=$now.ToString('o');pack=[IO.Path]::GetFileName($PackPath);bytes=$h.Bytes;sha256=$h.Sha256;
    workshop_item=$item;preview_bytes=$previewBytes;
    workshop=[ordered]@{status='PENDING_UPLOAD';expected_file_size=($h.Bytes+$previewBytes);checked_utc=$null;time_updated_utc=$null;file_size=$null};
    previous_release=$(if ($old) {$old.release} else {$null});fixes=@($N.fixes);checklist=@($N.checklist);notes=('handoff/FIXES.md#'+$N.release.ToLowerInvariant())}
Write-HOJson $P.Release $release
Write-HOJson (Join-Path $P.Root ('handoff/releases/'+$N.release+'.json')) $release
Remove-Item -LiteralPath $P.Next
$lines=@(('=== RELEASE '+$N.release+' | '+$now.ToString('o')+' ==='),
    ('Pack: '+$release.pack+' | '+$h.Bytes+' bytes | SHA256 '+$h.Sha256),
    'Da sua / thay doi:')+@($N.fixes | ForEach-Object {'  - '+$_})+@(
    'Can test:')+@($N.checklist | ForEach-Object {'  - ['+$_.id+'] '+$_.steps+' | Mong doi: '+$_.expect})+@(
    ('Chi tiet sua o dau, nhu the nao: handoff/FIXES.md muc "## '+$N.release+'"'),
    ('Workshop: CHO UPLOAD item '+$item+' (kich thuoc mong doi '+($h.Bytes+$previewBytes)+'). May 2 chua test duoc cho toi khi Steam co ban nay.'),
    '=== END RELEASE ===')
Add-HOStatus $P $lines
Write-Output ($lines -join [Environment]::NewLine)
if ($NoPush) {exit 0}
$r=Sync-HOGit $P ('Release '+$N.release+': fix notes and test checklist') @('handoff','AULORIAN_BUG_STATUS.txt','src/campaign/active-project-pack.json') -UseGhCredential:$UseGhCredential
if (-not $r.Pushed) {Write-Output ('CHUA DAY DUOC: '+$r.Error);exit 3}
Write-Output 'Da day len Git. Buoc tiep: upload pack len Workshop bang CA Launcher (Update item), roi chay Confirm-Workshop-Release.ps1.'
