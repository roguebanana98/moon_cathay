[CmdletBinding()]
param([string]$ProjectRoot,[string]$DetailsJsonFile,[switch]$NoPush,[switch]$UseGhCredential)
# MAY 1 (fix): after uploading in the CA Launcher, read the public Workshop details
# and mark handoff/RELEASE.json CONFIRMED when Steam shows an update newer than the
# release with the expected size. Size is a sanity check only; machine 2 verifies SHA256.
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'Aulorian.Handoff.psm1') -Force -DisableNameChecking
$P=Get-HOProject $ProjectRoot
$R=Read-HOJson $P.Release
if (-not $R) {throw 'Chua co handoff/RELEASE.json.'}
if ($DetailsJsonFile) {$raw=[IO.File]::ReadAllText($DetailsJsonFile)} else {
    $body='itemcount=1&publishedfileids%5B0%5D='+[uri]::EscapeDataString([string]$R.workshop_item)
    $raw=(Invoke-WebRequest -UseBasicParsing -Method Post -Uri 'https://api.steampowered.com/ISteamRemoteStorage/GetPublishedFileDetails/v1/' -ContentType 'application/x-www-form-urlencoded' -Body $body).Content
}
$d=@(($raw | ConvertFrom-Json).response.publishedfiledetails)[0]
if (-not $d -or [int]$d.result -ne 1) {throw ('Steam khong tra ve thong tin item '+$R.workshop_item)}
$updated=([datetimeoffset]::FromUnixTimeSeconds([int64]$d.time_updated)).UtcDateTime
$created=(ConvertTo-HODate $R.created_utc).ToUniversalTime()
$size=[int64]$d.file_size
$expected=[int64]$R.workshop.expected_file_size
$fresh=($updated -ge $created.AddMinutes(-5))
$sizeOk=($size -eq $expected)
$status=if ($fresh -and $sizeOk) {'CONFIRMED'} elseif ($fresh) {'SIZE_MISMATCH'} else {'PENDING_UPLOAD'}
$R.workshop.status=$status;$R.workshop.checked_utc=[datetime]::UtcNow.ToString('o')
$R.workshop.time_updated_utc=$updated.ToString('o');$R.workshop.file_size=$size
Write-HOJson $P.Release $R
Write-Output ('Workshop '+$R.workshop_item+': cap nhat '+$updated.ToString('o')+' | size '+$size+' / mong doi '+$expected+' => '+$status)
if ($status -eq 'PENDING_UPLOAD') {Write-Output 'Steam chua co ban upload moi hon ban phat hanh. Upload bang CA Launcher roi chay lai.';exit 4}
Add-HOStatus $P @(('=== WORKSHOP '+$R.release+' | '+$status+' | '+[datetime]::UtcNow.ToString('o')+' ==='),
    ('Steam time_updated '+$updated.ToString('o')+'; file_size '+$size+' (mong doi '+$expected+' = pack + anh preview).'),
    'Chi kiem kich thuoc qua API cong khai; SHA256 that duoc May 2 kiem khi bat dau test.',
    $(if ($status -eq 'CONFIRMED') {'May 2 co the lay ban nay tu Workshop va test.'} else {'KICH THUOC KHONG KHOP - kiem tra lai file da upload.'}))
if ($NoPush) {exit 0}
$r=Sync-HOGit $P ('Workshop '+$R.release+' '+$status) @('handoff/RELEASE.json','AULORIAN_BUG_STATUS.txt') -UseGhCredential:$UseGhCredential
if (-not $r.Pushed) {Write-Output ('CHUA DAY DUOC: '+$r.Error);exit 3}
Write-Output 'Da day trang thai Workshop len Git.'
