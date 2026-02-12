locals {
  keyvault_name = lower("kv-avd-${var.prefix}-${random_string.random.id}")
  storage_name  = lower(replace("stfxavduks${var.prefix}${random_string.random.id}", "-", ""))
  #diag_storage_name  = lower(replace("stdiagavduks${var.prefix}${random_string.random.id}", "-", ""))
  registration_token = azurerm_virtual_desktop_host_pool_registration_info.registrationinfo.token
  allow_list_ip      = var.allow_list_ip
  white_list_ip      = ["0.0.0.0"]
  tags = {
    environment     = var.environment
    ServiceWorkload = "Azure Virtual Desktop"
    CreationTimeUTC = timestamp()
    HISPName        = var.friendly_name
    #cm-resource-parent = module.avm_res_desktopvirtualization_hostpool.resource.id
  }
}
