write-host "Configuring FSLogix"

# Variables
$fileServer = "storageName.file.core.windows.net" # Change to the new provider FSLogix storage account name.
$user = "localhost\storageName" # Change to the new provider FSLogix storage account name.
$secret = "" # Copy the Azure Storage Account Key from the Azure Portal.
$profileShareVHD = "\\$($fileServer)\fsl-VHD-profiles" # Share name doesn't change between providers.
$profileShare365 = "\\$($fileServer)\fsl-365-profiles" # Share name doesn't change between providers.

# Execute Command In SYSTEM Context
New-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa" -Name "LsaCfgFlags" -Value 0 -Force
cmd.exe /c "cmdkey.exe /add:$fileServer /user:$($user) /pass:$($secret)"

## FSLogix Profile Container (User Profiles)
New-Item -Path "HKLM:\SOFTWARE" -Name "FSLogix" -ErrorAction Ignore
New-Item -Path "HKLM:\SOFTWARE\FSLogix" -Name "Profiles" -ErrorAction Ignore

# Enable FSLogix Profile Container
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "Enabled" -Value 1 -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "VHDLocations" -Value $profileShareVHD -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "DeleteLocalProfileWhenVHDShouldApply" -Value 1 -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "FlipFlopProfileDirectoryName" -Value 1 -PropertyType DWORD -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "IsDynamic" -Value 1 -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "SizeInMBs" -Value 30000 -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "ExcludeGroups" -Value "Administrators" -PropertyType String -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "ConcurrentUserSessions" -Value 0 -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "EnableSpecialRoamingProfile" -Value 1 -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "ProfileContainerNamingConvention" -Value "%sid%_%username%" -PropertyType String -Force

# Ensure VHDCompactDisk is defined
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Apps" -Name "VHDCompactDisk" -Value 1 -Force

# Performance and Stability Optimizations
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "KeepLocalDir" -Value 0 -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "VolumeType" -Value "VHDX" -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "AccessNetworkAsComputerObject" -Value 1 -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "FoldersToRemove" -PropertyType MultiString -Value "AppData\Local\Temp","AppData\Local\Microsoft\Windows\Explorer","AppData\Local\Microsoft\OneDrive\logs","AppData\Local\Microsoft\OneDrive\settings" -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "PreventLoginWithTempProfile" -Value 1 -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "LogonSyncMutexTimeout" -Value 60000 -Force

# Retry and Re-Attach Configuration for Better Resilience
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "LockedRetryCount" -Value 12 -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "LockedRetryInterval" -Value 5 -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "ReAttachIntervalSeconds" -Value 15 -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "ReAttachRetryCount" -Value 90 -Force

# Enable FSLogix Logging
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "LogonLogging" -Value 1 -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "LogFileSize" -Value 50 -Force  # Limit log file size to 10MB

# Optimize Profile Performance
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "IsTeamsContainerEnabled" -Value 1 -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "IncludeTeams" -Value 1 -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "RoamSearch" -Value 0 -Force
#####New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "ClearCacheOnForcedUnregister" -Value 0 -Force # Do not use this!
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "CleanupRecycleBin" -Value 1 -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "PreventLoginWithFailure" -Value 1 -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "NoProfileContainingFolder" -Value 1 -Force # Do not use
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "InstallAppxPackages" -Value 0 -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "ClearCacheOnLogoff" -Value 1 -Force # Review if needed after testing performance.
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "OutlookCachedMode" -Value 1 -Force # review performance
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "RemoveOrphanedOSTFilesOnLogoff" -Value 1 -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\Profiles" -Name "AllowConcurrentAccess" -Value 0 -Force

## FSLogix Office 365 Container (ODFC)
New-Item -Path "HKLM:\SOFTWARE\FSLogix" -Name "ODFC" -ErrorAction Ignore

# Set Outlook Folder Path
New-ItemProperty -Path "HKLM:\SOFTWARE\FSLogix\ODFC" -Name "OutlookFolderPath" -Value "%userprofile%\AppData\Local\Microsoft\Outlook" -Force

# Ensure FSLogix Policies exist
New-Item -Path "HKLM:\SOFTWARE\Policies\FSLogix\ODFC" -ErrorAction Ignore

# Apply ODFC Policy Settings
New-ItemProperty -Path "HKLM:\SOFTWARE\Policies\FSLogix\ODFC" -Name "Enabled" -Value 1 -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\Policies\FSLogix\ODFC" -Name "VHDLocations" -Value $profileShare365 -Force
New-ItemProperty -Path "HKLM:\SOFTWARE\Policies\FSLogix\ODFC" -Name "RedirectType" -Value 2 -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\Policies\FSLogix\ODFC" -Name "ReAttachRetryCount" -Value 90 -PropertyType DWORD -Force
#New-ItemProperty -Path "HKLM:\SOFTWARE\Policies\FSLogix\ODFC" -Name "ReAttachIntervalSeconds" -Value 15 -PropertyType DWORD -Force

write-host "Configuration Complete"