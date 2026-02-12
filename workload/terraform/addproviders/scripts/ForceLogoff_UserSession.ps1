# -----------------------------------------
# Script: ForceLogoff-UserSession.ps1
# Purpose: Force logoff a stuck AVD user session
# -----------------------------------------

# Set variables
$resourceGroupName = "Your-ResourceGroup-Name"
$hostPoolName = "Your-HostPool-Name"
$sessionHostName = "YourSessionHost.domain.com"  # Use FQDN of the session host
$userPrincipalName = "user@domain.com"           # UPN of the user to log off

# Optional: Connect to Azure (if not already authenticated)
Connect-AzAccount

# Optional: Set the Azure context to the subscription with a name matching '*RVD01'
$subscription = Get-AzSubscription | Where-Object { $_.Name -like '*RVD01' }
Set-AzContext -SubscriptionId $subscription.Id

# Optional: Ensure the Az.DesktopVirtualization module is available
Import-Module Az.DesktopVirtualization -ErrorAction SilentlyContinue

# Get the user session and force logoff
Get-AzWvdUserSession `
    -ResourceGroupName $resourceGroupName `
    -HostPoolName $hostPoolName `
    -SessionHostName $sessionHostName |
    Where-Object { $_.UserPrincipalName -eq $userPrincipalName } |
    Remove-AzWvdUserSession -Force

# Confirmation message
Write-Output "Forced logoff initiated for user $userPrincipalName on $sessionHostName."