# This ensures we have unique CAF compliant names for our resources.
module "naming" {
  source  = "Azure/naming/azurerm"
  version = "0.3.0"
}

# Sets RBAC permission for Key Vault (Uncomment if running with a different deployment account)
/*resource "azurerm_role_assignment" "keystor" {
  principal_id         = data.azurerm_client_config.current.object_id
  scope                = data.azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Administrator"
}*/

# Generate VM local password
resource "random_password" "vmpass" {
  length  = 20
  special = true
}

resource "azurerm_virtual_desktop_host_pool_registration_info" "registrationinfo" {
  expiration_date = timeadd(timestamp(), "48h")
  hostpool_id     = data.azurerm_virtual_desktop_host_pool.hostpool.id
  provider        = azurerm.spoke
}
