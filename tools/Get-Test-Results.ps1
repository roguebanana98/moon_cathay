[CmdletBinding()]
param([string]$ProjectRoot,[string]$Release,[int]$Last=3,[switch]$NoGitPull,[switch]$UseGhCredential)
# MAY 1 (fix): pull machine 2's results and print the latest test cycles
# (verdicts + every auto report recorded during each cycle).
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'Aulorian.Handoff.psm1') -Force -DisableNameChecking
$P=Get-HOProject $ProjectRoot
if (-not $NoGitPull) {
    $cred=if ($UseGhCredential) {Get-HOGhCredentialConfig} else {@()}
    $pull=Invoke-HOGit $P @('pull','--no-rebase','--no-edit') -AllowFail -Config $cred
    if ($pull.Code -ne 0) {Write-Output ('CANH BAO: git pull loi: '+$pull.Output)}
}
$R=Read-HOJson $P.Release
if (-not $Release -and $R) {$Release=$R.release}
$cycles=@(Get-HOTestCycles $P)
$pick=@($cycles | Where-Object {-not $Release -or $_.Release -eq $Release})
if ($pick.Count -gt $Last) {$pick=$pick[($pick.Count-$Last)..($pick.Count-1)]}
$out=@(('# Ket qua test '+$(if ($Release) {'ban '+$Release} else {'(tat ca)'})+' - lay luc '+[datetime]::Now.ToString('o')),
    ('Tong so chu ky cua ban nay: '+@($cycles | Where-Object {-not $Release -or $_.Release -eq $Release}).Count+'; hien '+$pick.Count+' chu ky cuoi.'),'')
if ($pick.Count -eq 0) {$out+='Chua co chu ky test nao tu May 2 cho ban nay.'}
foreach ($c in $pick) {
    $out+=('## Chu ky '+$c.Id+' | ban '+$c.Release+' | '+$(if ($c.Finished) {'DA KET THUC'} else {'CHUA KET THUC (may 2 chua chay Finish)'}))
    $out+=('Verdicts: '+$(if ($c.Verdicts.Count) {($c.Verdicts -join ' ; ')} else {'(chua co)'}))
    $out+='```'
    $out+=$c.Text.TrimEnd()
    $out+='```'
    $out+=''
}
$target=Join-Path $P.Root 'build/test-results/latest.md'
[IO.Directory]::CreateDirectory((Split-Path -Parent $target)) | Out-Null
[IO.File]::WriteAllText($target,($out -join "`n"),[Text.UTF8Encoding]::new($false))
Write-Output ($out -join [Environment]::NewLine)
Write-Output ('Da luu: '+$target)
