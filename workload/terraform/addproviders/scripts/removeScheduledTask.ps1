# Use this script in the event Intune has already deployed the Scheduled task App 
# and you need to remove it, to force the app installation again.

$taskName = "FSLogixCredentialSetup"
$file1 = "C:\ProgramData\FSLogixCredentialSetup.ps1"
$file2 = "C:\ProgramData\FSLogixCredentialSetup.log"

# Check if the scheduled task exists
if (Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue) {
    # Task exists, so remove it
    Unregister-ScheduledTask -TaskName $taskName -Confirm:$false
    Write-Output "The scheduled task '$taskName' has been removed."
} else {
    Write-Output "The scheduled task '$taskName' does not exist."
}

# Check and remove the first file
if (Test-Path $file1) {
    Remove-Item -Path $file1 -Force -ErrorAction SilentlyContinue
    Write-Output "File 1 '$file1' has been removed."
} else {
    Write-Output "File 1 '$file1' does not exist."
}

# Check and remove the second file
if (Test-Path $file2) {
    Remove-Item -Path $file2 -Force -ErrorAction SilentlyContinue
    Write-Output "File 2 '$file2' has been removed."
} else {
    Write-Output "File 2 '$file2' does not exist."
}