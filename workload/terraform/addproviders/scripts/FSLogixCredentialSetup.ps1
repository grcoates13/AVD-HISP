# Define variables
$TaskName = "FSLogixCredentialSetup"
$LogPath = "C:\ProgramData\FSLogixCredentialSetup.log"

# Start logging
Start-Transcript -Path $LogPath -Append

# Variables for FSLogix Storage Account
$fileServer = "stfxavdukshispcjm9.file.core.windows.net"  # FSLogix Storage Account
$user = "localhost\stfxavdukshispcjm9"  # FSLogix Storage Account User
$secret = "tvf+KHNNMfQ45MCCqyjjXqCm2qgDWXpUaTdfTmTnH4ObXRCiJaRUmZEwCpo1auciGdgL4YBaiIK1+AStmmwiNQ=="  # Storage Account Key

# Ensure SYSTEM Context Execution
$ErrorActionPreference = "Stop"

# Remove old FSLogix credential (if it exists)
Write-Host "Removing old FSLogix credential for $fileServer..."
cmd.exe /c "cmdkey.exe /delete:$fileServer"

# Set LSA registry setting for authentication
New-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa" -Name "LsaCfgFlags" -Value 0 -PropertyType DWORD -Force
Write-Host "LSA registry setting configured."

# Store credential persistently in Windows Credential Manager
cmd.exe /c "cmdkey.exe /add:$fileServer /user:$($user) /pass:$($secret)"
Write-Host "Credential stored in Windows Credential Manager."

# Confirm that the credential was stored
$creds = cmd.exe /c "cmdkey.exe /list"
if ($creds -match $fileServer) {
    Write-Host "Credential successfully stored for $fileServer"
} else {
    Write-Host "Failed to store credential for $fileServer"
    Stop-Transcript
    Exit 1
}

#Set ACLs on FSLogixCredentialSetup script to restrict access to only Administrators & SYSTEM
Write-Host "Setting ACLs on FSLogixCredentialSetup.ps1 file..."
$ScriptPath = "C:\ProgramData\FSLogixCredentialSetup.ps1"

# Remove inherited permissions
icacls $ScriptPath /inheritance:r

# Grant full control to SYSTEM and Administrators
icacls $ScriptPath /grant "SYSTEM:F"
icacls $ScriptPath /grant "Administrators:F"

# Remove access for standard users
icacls $ScriptPath /remove Users
icacls $ScriptPath /remove "Authenticated Users"

Write-Host "NTFS permissions updated: Only Administrators & SYSTEM can access the script."

#Set ACLs on FSLogixCredentialSetup log file to restrict access to only Administrators & SYSTEM
Write-Host "Setting ACLs on FSLogixCredentialSetup.log file..."
$LogPath = "C:\ProgramData\FSLogixCredentialSetup.log"

# Remove inherited permissions
icacls $LogPath /inheritance:r

# Grant full control to SYSTEM and Administrators
icacls $LogPath /grant "SYSTEM:F"
icacls $LogPath /grant "Administrators:F"

# Ensure SYSTEM can write to the log file
icacls $LogPath /grant "SYSTEM:W"

# Remove access for standard users
icacls $LogPath /remove Users
icacls $LogPath /remove "Authenticated Users"

Write-Host "NTFS permissions updated: Only SYSTEM and Administrators can access the log file, and SYSTEM can write to it."

# Stop logging
Stop-Transcript
