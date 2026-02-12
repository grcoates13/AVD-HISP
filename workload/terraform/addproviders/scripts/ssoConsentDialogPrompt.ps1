<#
.SYNOPSIS
    Hides the consent prompt dialog for Azure Virtual Desktop by assigning a target device group 
    to the relevant service principals.
.DESCRIPTION
    This script performs the following steps:
        1. Installs and imports the Microsoft.Graph module if needed.
        2. Connects to Microsoft Graph with the required scopes.
        3. Retrieves a target device group from Microsoft Entra ID using its display name.
        4. Retrieves service principal information (AppId and ObjectId) for:
           - Microsoft Remote Desktop
           - Windows Cloud Login
           - Azure Virtual Desktop
        5. Assigns the device group to each valid service principal.
.NOTES
    Reference: https://learn.microsoft.com/en-us/azure/virtual-desktop/configure-single-sign-on
#>

# Stop execution on errors
$ErrorActionPreference = "Stop"

# Define the display name of the target device group
$displayName = "Device-SG-AVD-SH-Hidden"
Write-Output "Fetching Device Group: $displayName"

# Ensure Microsoft Graph module is installed and imported
if (-not (Get-Module -ListAvailable -Name Microsoft.Graph)) {
    try {
        Write-Output "Installing Microsoft.Graph module..."
        Install-Module Microsoft.Graph -Scope CurrentUser -Force -AllowClobber
    }
    catch {
        Write-Error "❌ Failed to install Microsoft.Graph module: $_"
        exit 1
    }
}
Import-Module Microsoft.Graph

# Connect to Microsoft Graph if not already connected
try {
    if (-not (Get-MgContext)) {
        Write-Output "Connecting to Microsoft Graph..."
        Connect-MgGraph -Scopes "Directory.ReadWrite.All"
    }
}
catch {
    Write-Error "❌ Failed to connect to Microsoft Graph: $_"
    exit 1
}

# Retrieve the device group and extract its Object ID
try {
    $groupResult = Get-MgGroup -Filter "displayName eq '$displayName'"
    if (-not $groupResult) {
        Write-Error "❌ Error: Device group '$displayName' not found in Microsoft Entra ID."
        exit 1
    }
    $deviceGroupId = ($groupResult | Select-Object -ExpandProperty Id).Trim()
    if (-not $deviceGroupId) {
        Write-Error "❌ Error: Retrieved Device Group ID is empty."
        exit 1
    }
    Write-Output "✔ Device Group ID: $deviceGroupId"
}
catch {
    Write-Error "❌ Error retrieving device group '$displayName': $_"
    exit 1
}

# Function to retrieve service principal info (AppId and ObjectId) by display name
function Get-ServicePrincipalInfo {
    param (
        [Parameter(Mandatory = $true)]
        [string]$spName
    )
    try {
        # Retrieve the service principal by display name
        $sp = Get-MgServicePrincipal -Filter "displayName eq '$spName'" | Select-Object -First 1
        if ($sp -and $sp.AppId -and $sp.Id) {
            $spInfo = [PSCustomObject]@{
                DisplayName = $spName
                AppId       = $sp.AppId.Trim()
                ObjectId    = $sp.Id.Trim()
            }
            Write-Output "✔ Found Service Principal: $spName (AppId: $($spInfo.AppId), ObjectId: $($spInfo.ObjectId))"
            return $spInfo
        }
        else {
            Write-Warning "⚠ Warning: Service Principal '$spName' not found or missing required properties."
            return $null
        }
    }
    catch {
        Write-Warning "⚠ Warning: Error retrieving Service Principal '$spName': $_"
        return $null
    }
}

# Retrieve service principal information for required names
$remoteDesktopSPInfo = Get-ServicePrincipalInfo -spName "Microsoft Remote Desktop"
$cloudLoginSPInfo    = Get-ServicePrincipalInfo -spName "Windows Cloud Login"
$avdSPInfo           = Get-ServicePrincipalInfo -spName "Azure Virtual Desktop"

# Validate that the Azure Virtual Desktop service principal was retrieved
if (-not $avdSPInfo) {
    Write-Error "❌ Error: Azure Virtual Desktop Service Principal not found. Exiting script."
    exit 1
}

# Build a list of valid Service Principal Object IDs to update
$servicePrincipalIds = @(
    $remoteDesktopSPInfo.ObjectId,
    $cloudLoginSPInfo.ObjectId,
    $avdSPInfo.ObjectId
) | Where-Object { $_ -and $_ -is [string] }

if (-not $servicePrincipalIds) {
    Write-Error "❌ Error: No valid Service Principal IDs found. Exiting script."
    exit 1
}

# Assign the device group to each Service Principal
foreach ($spId in $servicePrincipalIds) {
    Write-Output "🔍 Processing Service Principal ID: $spId"
    try {
        Write-Output "🔄 Assigning Device Group '$displayName' to Service Principal ID: $spId"
        New-MgServicePrincipalRemoteDesktopSecurityConfigurationTargetDeviceGroup -ServicePrincipalId $spId -Id $deviceGroupId -ErrorAction Stop
        Write-Output "✅ Successfully assigned device group to SP ID: $spId"
    }
    catch {
        # Check if the error indicates that the target device group already exists
        if ($_.Exception.Message -match "already exists") {
            Write-Warning "⚠ Device group already assigned to SP ID: $spId. Skipping assignment."
        }
        else {
            Write-Error "❌ Error assigning device group to SP ID: $spId - $_"
        }
    }
}

Write-Output "🎯 Script execution complete."
