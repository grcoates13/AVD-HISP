resource "azurerm_resource_group" "net" {
  name     = "rg-avd-${var.prefix}-${var.environment}-${var.avdLocation}-${var.rg_network}"
  location = lookup(var.location_acronyms, var.avdLocation, var.avdLocation)
}
