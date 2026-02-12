output "subnet_name" {
  value       = azurerm_subnet.subnet.name
  description = "Providers Subnet Name"
}

output "subnet_id" {
  value       = azurerm_subnet.subnet.id
  description = "The ID of the Subnet"
}

output "nsg_name" {
  value       = module.nsg.nsg_name
  description = "Providers NSG Name"
}

output "nsg_id" {
  value       = module.nsg.nsg_id
  description = "The ID of the NSG"
}

output "azurerm_virtual_desktop_application_group" {
  description = "Name of the Azure Virtual Desktop DAG"
  value       = module.avm_res_desktopvirtualization_applicationgroup.resource
}

output "azurerm_virtual_desktop_host_pool" {
  description = "Name of the Azure Virtual Desktop host pool"
  value       = module.avm_res_desktopvirtualization_hostpool.resource
}

output "azurerm_virtual_desktop_workspace" {
  description = "Name of the Azure Virtual Desktop workspace"
  value       = module.avm_res_desktopvirtualization_workspace.resource
}

output "session_host_count" {
  description = "The number of VMs created"
  value       = var.rdsh_count
}
