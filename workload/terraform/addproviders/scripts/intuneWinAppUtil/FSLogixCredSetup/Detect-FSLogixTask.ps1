$task = Get-ScheduledTask -TaskName "FSLogixCredentialSetup" -ErrorAction SilentlyContinue
if ($task) { 
    Write-Output "Detected"
    Exit 0 
} else { 
    Write-Output "Not Detected"
    Exit 1 
}
