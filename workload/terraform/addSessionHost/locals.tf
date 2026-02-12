locals {
  registration_token = azurerm_virtual_desktop_host_pool_registration_info.registrationinfo.token
  tags = {
    environment     = var.environment
    ServiceWorkload = "Azure Virtual Desktop"
    CreationTimeUTC = timestamp()
    HISPName        = var.friendly_name
  }
}
