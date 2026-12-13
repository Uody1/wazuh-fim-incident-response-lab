<#
.SYNOPSIS
    Runs one FIM test action and records how long it took to see the alert.

.DESCRIPTION
    Creates, modifies, or deletes a file in the monitored folder, records the start
    time, and waits for you to press Enter when the alert appears in the Wazuh dashboard.
    The observed time is saved BEFORE it is displayed (the fix adopted after a lost
    timing in the original test run). Each result is appended to a CSV log.

.EXAMPLE
    .\Invoke-FimTest.ps1 -TestId C1 -Action Create -FileName formal-create-1.txt
    .\Invoke-FimTest.ps1 -TestId M1 -Action Modify -FileName formal-modify-1.txt -Approved:$false
    .\Invoke-FimTest.ps1 -TestId C1R -Action Create -FileName formal-create-1r.txt -Retest
#>
param(
    [Parameter(Mandatory)] [string] $TestId,
    [Parameter(Mandatory)] [ValidateSet('Create','Modify','Delete')] [string] $Action,
    [Parameter(Mandatory)] [string] $FileName,
    [bool]   $Approved      = $true,
    [switch] $Retest,
    [string] $MonitoredPath = 'C:\WazuhLab\Monitored',
    [string] $LogPath       = 'C:\WazuhLab\Evidence\test-log.csv'
)

$file = Join-Path $MonitoredPath $FileName

$start = Get-Date
switch ($Action) {
    'Create' { Set-Content -LiteralPath $file -Value "Test file created $($start.ToString('o'))" }
    'Modify' { Add-Content -LiteralPath $file -Value "Modified $($start.ToString('o'))" }
    'Delete' { Remove-Item -LiteralPath $file }
}

Write-Host "$TestId $Action of $FileName at $($start.ToString('o'))"
Write-Host "Check the dashboard about every 10 seconds. Press Enter as soon as the alert appears (or type 'none' after 120 s)."
$response = Read-Host

# Save the observation time first, then display it.
$observed = Get-Date
$delay    = if ($response -eq 'none') { $null } else { [math]::Round(($observed - $start).TotalSeconds, 2) }

[pscustomobject]@{
    TestId        = $TestId
    Retest        = [bool]$Retest
    Action        = $Action
    File          = $file
    Approved      = $Approved
    ActionTime    = $start.ToString('o')
    ObservedTime  = $observed.ToString('o')
    DelaySeconds  = $delay
    AlertSeen     = ($response -ne 'none')
} | Export-Csv -LiteralPath $LogPath -Append -NoTypeInformation

if ($null -eq $delay) { Write-Warning "${TestId}: no alert seen within the observation window." }
else { Write-Host "$TestId observation delay: $delay seconds (logged to $LogPath)" }
