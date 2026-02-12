data "azurerm_subscription" "current" {}

data "azurerm_client_config" "current" {}

#Virtual Hub Connection
data "azurerm_virtual_hub" "vhub" {
  provider            = azurerm.hub
  name                = var.hub_name
  resource_group_name = var.hub_connectivity_rg
}

/*data "azurerm_virtual_network" "remote" {
  provider            = azurerm.hub
  name                = var.hub_vnet
  resource_group_name = var.hub_connectivity_rg
}*/

/*data "azurerm_virtual_network" "identity" {
  provider            = azurerm.identity
  name                = var.identity_vnet
  resource_group_name = var.identity_rg
}*/
