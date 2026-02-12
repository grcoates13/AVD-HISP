variable "avdLocation" {
  description = "Location abbreviation for the Azure region"
  type        = string
}

variable "prefix" {
  description = "The prefix for naming resources"
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
}

variable "network_rg_name" {
  description = "Network resource group name"
  type        = string
}

variable "network_rg_location" {
  description = "Location of the NSG resource group"
  type        = string
}

variable "random_string" {
  description = "Random string"
  type        = string
}

variable "nsg_name" {
  description = "Network security group name"
  type        = string
}

resource "azurerm_network_security_group" "res-0" {
  location            = var.network_rg_location
  name                = "${var.nsg_name}-${substr(var.avdLocation, 0, 5)}-${var.prefix}-${var.random_string}"
  resource_group_name = var.network_rg_name
  tags                = var.tags

  lifecycle {
    ignore_changes = [security_rule]
  }
}

resource "azurerm_network_security_rule" "AzureCloud" {
  network_security_group_name = azurerm_network_security_group.res-0.name
  resource_group_name         = var.network_rg_name
  name                        = "ShortPath-UDP-3390-In"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "UDP"
  source_port_range           = "*"
  destination_port_range      = "3390"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
}

resource "azurerm_network_security_rule" "DenyALLInbound" {
  network_security_group_name = azurerm_network_security_group.res-0.name
  resource_group_name         = var.network_rg_name
  name                        = "DenyALLInbound"
  priority                    = 4096
  direction                   = "Inbound"
  access                      = "Deny"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
}

resource "azurerm_network_security_rule" "AzureCloud" {
  network_security_group_name = azurerm_network_security_group.res-0.name
  resource_group_name         = var.network_rg_name
  name                        = "AzureCloud"
  priority                    = 110
  direction                   = "Outbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "8443"
  source_address_prefix       = "*"
  destination_address_prefix  = "AzureCloud"
}

resource "azurerm_network_security_rule" "AzureMarketplace" {
  network_security_group_name = azurerm_network_security_group.res-0.name
  resource_group_name         = var.network_rg_name
  name                        = "AzureMarketplace"
  priority                    = 130
  direction                   = "Outbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "*"
  destination_address_prefix  = "AzureFrontDoor.Frontend"
}

resource "azurerm_network_security_rule" "InternetHttp" {
  network_security_group_name = azurerm_network_security_group.res-0.name
  resource_group_name         = var.network_rg_name
  name                        = "InternetHttp"
  priority                    = 140
  direction                   = "Outbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  source_address_prefix       = "*"
  destination_address_prefix  = "Internet"
}

resource "azurerm_network_security_rule" "InternetHttps" {
  network_security_group_name = azurerm_network_security_group.res-0.name
  resource_group_name         = var.network_rg_name
  name                        = "InternetHttps"
  priority                    = 150
  direction                   = "Outbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "*"
  destination_address_prefix  = "Internet"
}

resource "azurerm_network_security_rule" "AzureMonitor" {
  network_security_group_name = azurerm_network_security_group.res-0.name
  resource_group_name         = var.network_rg_name
  name                        = "AzureMonitor"
  priority                    = 120
  direction                   = "Outbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "*"
  destination_address_prefix  = "AzureMonitor"
}

resource "azurerm_network_security_rule" "AVDServiceTraffic" {
  network_security_group_name = azurerm_network_security_group.res-0.name
  resource_group_name         = var.network_rg_name
  name                        = "AVDServiceTraffic"
  priority                    = 100
  direction                   = "Outbound"
  access                      = "Allow"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "443"
  source_address_prefix       = "*"
  destination_address_prefix  = "WindowsVirtualDesktop"
}

resource "azurerm_network_security_rule" "AzureCloud" {
  network_security_group_name = azurerm_network_security_group.res-0.name
  resource_group_name         = var.network_rg_name
  name                        = "ShortPath-UDP-3390-Out"
  priority                    = 160
  direction                   = "Outbound"
  access                      = "Allow"
  protocol                    = "UDP"
  source_port_range           = "*"
  destination_port_range      = "3390"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
}

/*resource "azurerm_network_security_rule" "DenyALLOutbound" {
  network_security_group_name = azurerm_network_security_group.res-0.name
  resource_group_name         = var.network_rg_name
  name                        = "DenyALLOutbound"
  priority                    = 4096
  direction                   = "Outbound"
  access                      = "Deny"
  protocol                    = "*"
  source_port_range           = "*"
  destination_port_range      = "*"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
}*/

output "nsg_name" {
  value = azurerm_network_security_group.res-0.name
}

output "nsg_id" {
  value = azurerm_network_security_group.res-0.id
}
