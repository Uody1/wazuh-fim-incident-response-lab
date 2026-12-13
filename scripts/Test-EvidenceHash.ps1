<#
.SYNOPSIS
    Re-checks an evidence file against its saved SHA-256 hash record. Returns True or False.

.EXAMPLE
    .\Test-EvidenceHash.ps1 -EvidencePath C:\WazuhLab\Evidence\formal-events.csv -HashRecord C:\WazuhLab\Evidence\formal-events-hash.csv
#>
param(
    [Parameter(Mandatory)] [string] $EvidencePath,
    [Parameter(Mandatory)] [string] $HashRecord
)

$current = (Get-FileHash -LiteralPath $EvidencePath -Algorithm SHA256).Hash
$saved   = (Import-Csv -LiteralPath $HashRecord).Hash

$match = $current -eq $saved
if (-not $match) { Write-Warning "Evidence no longer matches its recorded hash. Preserve both and investigate." }
$match
