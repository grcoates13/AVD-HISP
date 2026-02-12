$TaskName = "FSLogixCredentialSetup"
$ScriptPath = "C:\ProgramData\FSLogixCredentialSetup.ps1"

# Ensure script is saved in a persistent location
Copy-Item -Path "$PSScriptRoot\FSLogixCredentialSetup.ps1" -Destination $ScriptPath -Force

# Create Scheduled Task Action
$Action = New-ScheduledTaskAction -Execute "powershell.exe" -Argument "-ExecutionPolicy Bypass -File `"$ScriptPath`""

# Create Trigger - Runs at system startup
$Trigger = New-ScheduledTaskTrigger -AtStartup

# Create Principal - Runs in SYSTEM context
$Principal = New-ScheduledTaskPrincipal -UserId "SYSTEM" -LogonType ServiceAccount -RunLevel Highest

# Create Task Settings
$Settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable

# Register Scheduled Task
Register-ScheduledTask -TaskName $TaskName -Description "Ensures FSLogix storage credentials persist at startup" -Action $Action -Trigger $Trigger -Principal $Principal -Settings $Settings -Force

Write-Host "Scheduled Task '$TaskName' created successfully."
