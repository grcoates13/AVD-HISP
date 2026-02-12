# This script assigns the Key Vault Secrets User role to the system-assigned managed identity of the specified VMs in Azure.
# Parameters
$vmNames = "hisp-dem-oh15-3" # Comma-separated list of VM names
$subscriptionId = "6029a58d-3d05-4787-ba1f-9ead7fe08aef" # Subscription ID where the AVD VMs are located
$resourceGroupName = "rg-avd-hisp-prd-uks-hostpool" # This is the resource group where the AVD VMs are located
$keyVaultName = "kv-avd-hisp-0fny" # Name of the Key Vault to which you want to assign access
$keyVaultResourceGroup = "rg-avd-hisp-prd-uks-service-objects"  # Resource group where the Key Vault is located
$roleName = "Key Vault Secrets User" # Role to assign (e.g., Key Vault Secrets User, Key Vault Reader, etc.)

# Login and set context (Optional if already logged in)
#Connect-AzAccount
Set-AzContext -SubscriptionId $subscriptionId

# Get the Key Vault
$keyVault = Get-AzKeyVault -VaultName $keyVaultName -ResourceGroupName $keyVaultResourceGroup
$keyVaultId = $keyVault.ResourceId

# Get the role definition
$roleDef = Get-AzRoleDefinition -Name $roleName

# Convert to array
$vmNameArray = $vmNames -split ','

foreach ($vmName in $vmNameArray) {
    $vm = Get-AzVM -ResourceGroupName $resourceGroupName -Name $vmName.Trim()
    
    # Get the VM identity
    if ($vm.Identity.Type -eq "SystemAssigned") {
        $principalId = $vm.Identity.PrincipalId
        Write-Host "Assigning $($vm.Name) identity ($principalId) to Key Vault RBAC..."

        # Assign RBAC role
        New-AzRoleAssignment `
            -ObjectId $principalId `
            -RoleDefinitionId $roleDef.Id `
            -Scope $keyVaultId `
            -ErrorAction SilentlyContinue
    }
    else {
        Write-Warning "$($vm.Name) does not have a system-assigned identity."
    }
}
