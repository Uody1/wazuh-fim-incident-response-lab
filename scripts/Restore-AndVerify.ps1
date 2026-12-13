<#
.SYNOPSIS
    Restores a file from the Backup folder and verifies it with SHA-256.

.DESCRIPTION
    If the file still exists in the monitored folder (an unexpected modification),
    a copy is preserved in the Evidence folder before it is overwritten.
    After restoring, check the Wazuh dashboard for the recovery alert.

.EXAMPLE
    .\Restore-AndVerify.ps1 -FileName formal-modify-1.txt
    .\Restore-AndVerify.ps1 -FileName formal-delete-1.txt
#>
param(
    [Parameter(Mandatory)] [string] $FileName,
    [string] $MonitoredPath = 'C:\WazuhLab\Monitored',
    [string] $BackupPath    = 'C:\WazuhLab\Backup',
    [string] $EvidencePath  = 'C:\WazuhLab\Evidence'
)

$target = Join-Path $MonitoredPath $FileName
$backup = Join-Path $BackupPath    $FileName

if (-not (Test-Path -LiteralPath $backup)) { Write-Error "No backup found at $backup"; return }

# Preserve the changed file before overwriting it.
if (Test-Path -LiteralPath $target) {
    $stamp     = (Get-Date).ToString('yyyyMMdd-HHmmss')
    $preserved = Join-Path $EvidencePath "$stamp-changed-$FileName"
    Copy-Item -LiteralPath $target -Destination $preserved
    $h = (Get-FileHash -LiteralPath $preserved -Algorithm SHA256).Hash
    Write-Host "Preserved changed file as $preserved (SHA-256 $h)"
}

Copy-Item -LiteralPath $backup -Destination $target -Force

$match = (Get-FileHash -LiteralPath $backup -Algorithm SHA256).Hash -eq (Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash
Write-Host "Restored $FileName at $((Get-Date).ToString('o')). Hash matches backup: $match"
if (-not $match) { Write-Warning "Mismatch. Do not consider recovery complete; investigate." }
$match
