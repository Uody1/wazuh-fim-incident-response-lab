<#
.SYNOPSIS
    Copies an alert export into the Evidence folder, verifies the copy, and records its SHA-256 hash.

.EXAMPLE
    .\Save-Evidence.ps1 -SourcePath "$env:USERPROFILE\Downloads\events-2026-12-03.csv" -EvidenceName formal-events.csv
#>
param(
    [Parameter(Mandatory)] [string] $SourcePath,
    [Parameter(Mandatory)] [string] $EvidenceName,
    [string] $EvidenceDir = 'C:\WazuhLab\Evidence'
)

$dest     = Join-Path $EvidenceDir $EvidenceName
$hashFile = Join-Path $EvidenceDir ([IO.Path]::GetFileNameWithoutExtension($EvidenceName) + '-hash.csv')

Copy-Item -LiteralPath $SourcePath -Destination $dest -ErrorAction Stop

$original = Get-FileHash -LiteralPath $SourcePath -Algorithm SHA256
$copy     = Get-FileHash -LiteralPath $dest       -Algorithm SHA256

if ($original.Hash -ne $copy.Hash) {
    Write-Error "Hash mismatch. Keep both files and investigate before using this evidence."
    return
}

$copy | Select-Object Algorithm, Hash, Path, @{n='CollectedAt'; e={ (Get-Date).ToString('o') }}, @{n='Source'; e={ $SourcePath }} |
    Export-Csv -LiteralPath $hashFile -NoTypeInformation

Write-Host "Copy verified. SHA-256: $($copy.Hash)"
Write-Host "Hash record saved to $hashFile"
