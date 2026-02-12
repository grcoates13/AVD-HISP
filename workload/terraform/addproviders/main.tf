# This ensures we have unique CAF compliant names for our resources.
module "naming" {
  source  = "Azure/naming/azurerm"
  version = "0.3.0"
}

# generate a random string (consisting of four characters)
resource "random_string" "random" {
  length  = 4
  upper   = false
  special = false
}

#create the NSG for the provider subnet
module "nsg" {
  source              = "./modules/nsg"
  nsg_name            = var.nsg
  tags                = local.tags
  prefix              = var.prefix
  avdLocation         = var.avdLocation
  network_rg_location = data.azurerm_resource_group.network.location
  network_rg_name     = data.azurerm_resource_group.network.name
  random_string       = random_string.random.result
}

# Create the provider subnet
resource "azurerm_subnet" "subnet" {
  name                 = "${var.snet}-${substr(var.avdLocation, 0, 5)}-${var.prefix}-${random_string.random.result}"
  resource_group_name  = data.azurerm_resource_group.network.name
  virtual_network_name = data.azurerm_virtual_network.vnet.name
  address_prefixes     = var.subnet_range
  depends_on           = [module.nsg]
}

# Associate the NSG with the new provider subnet
resource "azurerm_subnet_network_security_group_association" "nsg_assoc" {
  subnet_id                 = azurerm_subnet.subnet.id
  network_security_group_id = module.nsg.nsg_id
  depends_on                = [azurerm_subnet.subnet]
}

## The firewall rules are being handled independently of this deployment.
/*#Creates the Azure Virtual Desktop Firewall Rules
module "firewall" {
  source              = "./firewallrules"
  avdLocation         = var.avdLocation
  prefix              = var.prefix
  fw_policy           = var.fw_policy
  hub_subscription_id = var.hub_subscription_id
  hub_connectivity_rg = var.hub_connectivity_rg
}*/

/*# Sets RBAC permission for Key Vault
resource "azurerm_role_assignment" "keystor" {
  principal_id         = data.azurerm_client_config.current.object_id
  scope                = data.azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Administrator"
}*/

# Generate VM local password
resource "random_password" "vmpass" {
  length  = 20
  special = true
}

# Create Key Vault Secret
resource "azurerm_key_vault_secret" "localpassword" {
  provider     = azurerm.spoke
  key_vault_id = data.azurerm_key_vault.keyvault.id
  name         = "vmlocalpassword-${random_string.random.result}"
  value        = random_password.vmpass.result
  content_type = "Password"

  depends_on = []

  lifecycle {
    ignore_changes = [tags]
  }
}

# Get an existing Azure AD group that will be assigned to the application group
data "azuread_group" "existing" {
  display_name     = var.user_group_name
  security_enabled = true
}

# Get an existing built-in role definition
data "azurerm_role_definition" "this" {
  name = "Desktop Virtualization User"
}

# Create Azure Virtual Desktop application group
module "avm_res_desktopvirtualization_applicationgroup" {
  source                                                         = "Azure/avm-res-desktopvirtualization-applicationgroup/azurerm"
  enable_telemetry                                               = var.enable_telemetry
  version                                                        = "0.1.2"
  virtual_desktop_application_group_name                         = "${var.dag}-${var.prefix}-${var.environment}-${var.avdLocation}-${random_string.random.result}"
  virtual_desktop_application_group_type                         = "Desktop"
  virtual_desktop_application_group_host_pool_id                 = module.avm_res_desktopvirtualization_hostpool.resource.id
  virtual_desktop_application_group_resource_group_name          = data.azurerm_resource_group.service_objects.name
  virtual_desktop_application_group_location                     = data.azurerm_resource_group.service_objects.location
  user_group_name                                                = var.user_group_name
  virtual_desktop_application_group_tags                         = local.tags
  virtual_desktop_application_group_friendly_name                = var.friendly_name
  virtual_desktop_application_group_description                  = "This application group provides ${var.friendly_name} with a Secure Remote Desktop experience."
  virtual_desktop_application_group_default_desktop_display_name = "SCCL's vDesktop"
}

# Assign the Azure AD group to the application group
resource "azurerm_role_assignment" "this" {
  principal_id                     = data.azuread_group.existing.object_id
  scope                            = module.avm_res_desktopvirtualization_applicationgroup.resource.id
  role_definition_id               = data.azurerm_role_definition.this.id
  skip_service_principal_aad_check = false
}

# Create Azure Virtual Desktop workspace
module "avm_res_desktopvirtualization_workspace" {
  source              = "Azure/avm-res-desktopvirtualization-workspace/azurerm"
  version             = "0.1.2"
  enable_telemetry    = var.enable_telemetry
  resource_group_name = data.azurerm_resource_group.service_objects.name
  location            = data.azurerm_resource_group.service_objects.location
  description         = "This workspace provides ${var.friendly_name} with a Secure Remote Desktop experience."
  name                = "${var.workspace}-${var.prefix}-${var.environment}-${var.avdLocation}-${random_string.random.result}"
  tags                = local.tags
}

resource "azurerm_virtual_desktop_workspace_application_group_association" "workappgrassoc" {
  application_group_id = module.avm_res_desktopvirtualization_applicationgroup.resource.id
  workspace_id         = module.avm_res_desktopvirtualization_workspace.resource.id
}

module "avm_res_desktopvirtualization_hostpool" {
  source  = "Azure/avm-res-desktopvirtualization-hostpool/azurerm"
  version = "0.1.4"

  virtual_desktop_host_pool_location                 = data.azurerm_resource_group.hostpool.location
  virtual_desktop_host_pool_name                     = "${var.hostpool}-${var.prefix}-${var.environment}-${var.avdLocation}-${random_string.random.result}"
  virtual_desktop_host_pool_type                     = "Pooled" // "Personal" or "Pooled"
  virtual_desktop_host_pool_resource_group_name      = data.azurerm_resource_group.service_objects.name
  virtual_desktop_host_pool_friendly_name            = var.friendly_name
  virtual_desktop_host_pool_description              = "This host pool provides ${var.friendly_name} with a Secure Remote Desktop experience."
  virtual_desktop_host_pool_load_balancer_type       = "BreadthFirst" // "DepthFirst" or "BreadthFirst"
  virtual_desktop_host_pool_custom_rdp_properties    = "drivestoredirect:s:;audiomode:i:2;videoplaybackmode:i:1;redirectclipboard:i:1;redirectprinters:i:0;devicestoredirect:s:;redirectcomports:i:0;redirectsmartcards:i:0;usbdevicestoredirect:s:;enablecredsspsupport:i:1;use multimon:i:0;redirectwebauthn:i:0;enablerdsaadauth:i:1;autoreconnection enabled:i:0;audiocapturemode:i:0;encode redirected video capture:i:0;camerastoredirect:s:;redirectlocation:i:0;screen mode id:i:1;smart sizing:i:1;dynamic resolution:i:1;bandwidthautodetect:i:0;networkautodetect:i:0;compression:i:1"
  virtual_desktop_host_pool_maximum_sessions_allowed = 16
  virtual_desktop_host_pool_start_vm_on_connect      = true
  resource_group_name                                = data.azurerm_resource_group.hostpool.name
  tags = local.tags
  virtual_desktop_host_pool_scheduled_agent_updates = {
    enabled = "true"
    schedule = tolist([{
      day_of_week = "Sunday"
      hour_of_day = 0
    }])
  }
}

resource "azurerm_virtual_desktop_host_pool_registration_info" "registrationinfo" {
  expiration_date = timeadd(timestamp(), "48h")
  hostpool_id     = module.avm_res_desktopvirtualization_hostpool.resource.id
}

# Create Azure Virtual Desktop scaling plan
module "avm_res_desktopvirtualization_scaling_plan" {
  source                                           = "Azure/avm-res-desktopvirtualization-scalingplan/azurerm"
  enable_telemetry                                 = var.enable_telemetry
  version                                          = "0.1.2"
  virtual_desktop_scaling_plan_name                = "${var.scplan}-${var.prefix}-${var.environment}-${var.avdLocation}-${random_string.random.result}"
  virtual_desktop_scaling_plan_location            = data.azurerm_resource_group.service_objects.location
  virtual_desktop_scaling_plan_resource_group_name = data.azurerm_resource_group.service_objects.name
  virtual_desktop_scaling_plan_time_zone           = "GMT Standard Time"
  virtual_desktop_scaling_plan_description         = "${var.prefix} ${random_string.random.result} Scaling Plan"
  virtual_desktop_scaling_plan_tags                = local.tags
  virtual_desktop_scaling_plan_host_pool = toset(
    [
      {
        hostpool_id          = module.avm_res_desktopvirtualization_hostpool.resource.id
        scaling_plan_enabled = true
      }
    ]
  )
  virtual_desktop_scaling_plan_schedule = toset(
    [
      {
        name                                 = "Weekday"
        days_of_week                         = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"]
        ramp_up_start_time                   = "09:00"
        ramp_up_load_balancing_algorithm     = "BreadthFirst"
        ramp_up_minimum_hosts_percent        = 50
        ramp_up_capacity_threshold_percent   = 80
        peak_start_time                      = "10:00"
        peak_load_balancing_algorithm        = "DepthFirst"
        ramp_down_start_time                 = "17:00"
        ramp_down_load_balancing_algorithm   = "BreadthFirst"
        ramp_down_minimum_hosts_percent      = 50
        ramp_down_force_logoff_users         = true
        ramp_down_wait_time_minutes          = 15
        ramp_down_notification_message       = "The session will end in 15 minutes."
        ramp_down_capacity_threshold_percent = 50
        ramp_down_stop_hosts_when            = "ZeroActiveSessions"
        off_peak_start_time                  = "18:00"
        off_peak_load_balancing_algorithm    = "BreadthFirst"
      },
      {
        name                                 = "Weekend"
        days_of_week                         = ["Saturday"]
        ramp_up_start_time                   = "09:00"
        ramp_up_load_balancing_algorithm     = "BreadthFirst"
        ramp_up_minimum_hosts_percent        = 50
        ramp_up_capacity_threshold_percent   = 80
        peak_start_time                      = "10:00"
        peak_load_balancing_algorithm        = "DepthFirst"
        ramp_down_start_time                 = "17:00"
        ramp_down_load_balancing_algorithm   = "BreadthFirst"
        ramp_down_minimum_hosts_percent      = 50
        ramp_down_force_logoff_users         = true
        ramp_down_wait_time_minutes          = 15
        ramp_down_notification_message       = "The session will end in 15 minutes."
        ramp_down_capacity_threshold_percent = 50
        ramp_down_stop_hosts_when            = "ZeroActiveSessions"
        off_peak_start_time                  = "18:00"
        off_peak_load_balancing_algorithm    = "BreadthFirst"
      },
      {
        name                                 = "Patching"
        days_of_week                         = ["Sunday"]
        ramp_up_start_time                   = "09:00"
        ramp_up_load_balancing_algorithm     = "BreadthFirst"
        ramp_up_minimum_hosts_percent        = 50
        ramp_up_capacity_threshold_percent   = 80
        peak_start_time                      = "10:00"
        peak_load_balancing_algorithm        = "DepthFirst"
        ramp_down_start_time                 = "16:00"
        ramp_down_load_balancing_algorithm   = "BreadthFirst"
        ramp_down_minimum_hosts_percent      = 100
        ramp_down_force_logoff_users         = true
        ramp_down_wait_time_minutes          = 15
        ramp_down_notification_message       = "Patching in progress. Please save your work."
        ramp_down_capacity_threshold_percent = 1
        ramp_down_stop_hosts_when            = "ZeroActiveSessions"
        off_peak_start_time                  = "23:59"
        off_peak_load_balancing_algorithm    = "DepthFirst"
      }
    ]
  )
}
