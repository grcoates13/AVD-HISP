data "azurerm_subscription" "current" {}

data "azurerm_client_config" "current" {}

#Get the AVD Virtual Network data
data "azurerm_virtual_network" "vnet" {
  provider            = azurerm.spoke
  name                = "${var.vnet}-${substr(var.avdLocation, 0, 5)}-${var.prefix}"
  resource_group_name = data.azurerm_resource_group.network.name
}

/*# Get the private endpoint subnet data
data "azurerm_subnet" "pesubnet" {
  name                 = "${var.pesnet}-${substr(var.avdLocation, 0, 5)}-${var.prefix}"
  resource_group_name  = data.azurerm_resource_group.network.name
  virtual_network_name = "${var.vnet}-${substr(var.avdLocation, 0, 5)}-${var.prefix}"
  provider             = azurerm.spoke
}*/

# Get the Resource Group data
data "azurerm_resource_group" "network" {
  name = "rg-avd-${var.prefix}-${var.environment}-${var.avdLocation}-network"
}

data "azurerm_resource_group" "storage" {
  name = "rg-avd-${var.prefix}-${var.environment}-${var.avdLocation}-storage"
}

data "azurerm_resource_group" "hostpool" {
  name = "rg-avd-${var.prefix}-${var.environment}-${var.avdLocation}-hostpool"
}

data "azurerm_resource_group" "service_objects" {
  name = "rg-avd-${var.prefix}-${var.environment}-${var.avdLocation}-service-objects"
}

data "azurerm_resource_group" "monitoring" {
  name = "rg-avd-${var.prefix}-${var.environment}-${var.avdLocation}-monitoring"
}

#Existing Keyvault
data "azurerm_key_vault" "keyvault" {
  name                = var.keyvault_name
  resource_group_name = data.azurerm_resource_group.service_objects.name
}

# Existing local admin secret
data "azurerm_key_vault_secret" "localpassword" {
  provider     = azurerm.spoke
  key_vault_id = data.azurerm_key_vault.keyvault.id
  name         = "vmlocalpassword-${var.random_string}"
}

# AVD Hostpool
data "azurerm_virtual_desktop_host_pool" "hostpool" {
  name                = "${var.hostpool}-${var.prefix}-${var.environment}-${var.avdLocation}-${var.random_string}"
  resource_group_name = data.azurerm_resource_group.service_objects.name
  provider            = azurerm.spoke
}

# Host subnet
data "azurerm_subnet" "subnet" {
  name                 = "${var.snet}-${substr(var.avdLocation, 0, 5)}-${var.prefix}-${var.random_string}"
  resource_group_name  = data.azurerm_resource_group.network.name
  virtual_network_name = "${var.vnet}-${substr(var.avdLocation, 0, 5)}-${var.prefix}"
  provider             = azurerm.spoke
}
