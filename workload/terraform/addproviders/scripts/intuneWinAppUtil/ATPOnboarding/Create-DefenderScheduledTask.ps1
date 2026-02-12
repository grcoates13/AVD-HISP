$TaskName = "ATP_Onboarding"
$ScriptPath = "C:\ProgramData\ATP\WindowsDefenderATPLocalOnboardingScript.cmd"

# Ensure script is copied to a known location
$TargetDir = "C:\ProgramData\ATP"
if (-not (Test-Path $TargetDir)) {
    New-Item -ItemType Directory -Path $TargetDir -Force
}
Copy-Item -Path ".\WindowsDefenderATPLocalOnboardingScript.cmd" -Destination $ScriptPath -Force

$Action = New-ScheduledTaskAction -Execute "cmd.exe" -Argument "/c $ScriptPath"
$Trigger = New-ScheduledTaskTrigger -AtStartup
$Principal = New-ScheduledTaskPrincipal -UserId "SYSTEM" -RunLevel Highest

$Task = New-ScheduledTask -Action $Action -Trigger $Trigger -Principal $Principal -Description "Run ATP Onboarding Script at startup"
Register-ScheduledTask -TaskName $TaskName -InputObject $Task -Force
