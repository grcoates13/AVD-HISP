variable "avdLocation" {
  description = "Location of the resource group."
}

variable "location_acronyms" {
  description = "Mapping of location acronyms to full Azure location names"
  type        = map(string)
  default = {
    "uks" = "uksouth",
    "ukw" = "ukwest"
  }
}

variable "hub_name" {
  type        = string
  description = "virtual hub name for peering the spoke vnet."
}

variable "environment" {
  type        = string
  description = "Environment name sets the type of environment (Development (dev), Test (test), Production (prod)) that will be deployed, this information will be use as part of the resources naming."
}

/*variable "intune_mdm_id" {
  type        = string
  description = "Intune MDM ID"
}*/

variable "rg_so" {
  type        = string
  description = "Name of the Resource group in which to deploy service objects"
}

variable "rg_stor" {
  type        = string
  description = "Name of the Resource group in which to deploy storage"
}

variable "rg_network" {
  type        = string
  description = "Name of the Resource group in which to deploy network resources"
}

variable "rg_pool" {
  description = "Resource group AVD machines will be deployed to"
}

variable "rg_avdi" {
  type        = string
  description = "Name of the Resource group in which to deploy avd hosts"
}

variable "pvlink_rg" {
  type        = string
  description = "Name of the Resource group in which the existing file private dns zone is created."
}

/*variable "identity_vnet" {
  type        = string
  description = "Name of the vnet in which to identity resources are deployed"
}*/

variable "vnet" {
  type        = string
  description = "Name of avd vnet"
}

variable "snet" {
  type        = string
  description = "Name of subnet"
}

variable "pesnet" {
  type        = string
  description = "Name of subnet"
}

variable "hub_connectivity_rg" {
  type        = string
  description = "The resource group for AD VM"
}
/*variable "hub_vnet" {
  type        = string
  description = "Name of domain controller vnet"
}*/

variable "pesubnet_range" {
  type        = list(string)
  description = "Address range for private endpoints subnet"
}

variable "rg_terraformNetwork" {
  type        = string
  description = "Name of the Resource group in which to deploy terraform network resources"
}

variable "snet_terraform" {
  type        = string
  description = "Name of subnet in which to deploy terraform network resources"
}


variable "vnet_terraform" {
  type        = string
  description = "Name of the vnet in which to deploy terraform network resources"
}

variable "nsg" {
  type        = string
  description = "Name of the nsg"
}

variable "rt" {
  type        = string
  description = "Name of the route table"
}

variable "domain_name" {
  type        = string
  description = "Name of the AAD Kerberos Domain for joining the Storage Account to the domain"
}

variable "domain_guid" {
  type        = string
  description = "GUID of the AAD Kerberos Domain for joining the Storage Account to the domain"
}
variable "dag" {
  type        = string
  description = "Name of the Azure Virtual Desktop desktop application group"
}

variable "rag" {
  type        = string
  description = "Name of the Azure Virtual Desktop remote application group"
}

variable "pag" {
  type        = string
  description = "Name of the Azure Virtual Desktop remote application group"
}

variable "scplan" {
  type        = string
  description = "Name of the session host scaling plan"
}

variable "rg_shared_name" {
  type        = string
  description = "Name of the Resource group in which to deploy shared resources"
}

/*variable "rg_image_name" {
  type        = string
  description = "Name of the Resource group in which to deploy image resources"
}*/

variable "workspace" {
  type        = string
  description = "Name of the Azure Virtual Desktop workspace"
}

variable "pworkspace" {
  type        = string
  description = "Name of the Azure Virtual Desktop Personal workspace"
}

variable "hostpool" {
  type        = string
  description = "Name of the Azure Virtual Desktop host pool"
}

variable "personalpool" {
  type        = string
  description = "Name of the Azure Virtual Desktop host pool"
}

variable "raghostpool" {
  type        = string
  description = "Name of the Azure Virtual Desktop remote app group"
}

variable "ragworkspace" {
  type        = string
  description = "Name of the Azure Virtual Desktop workspace"
}

variable "dns_servers" {
  type        = list(string)
  description = "Custom DNS configuration"
}

variable "vnet_range" {
  type        = list(string)
  description = "Address range for deployment VNet"
}
variable "subnet_range" {
  type        = list(string)
  description = "Address range for session host subnet"
}

variable "user_group_name" {
  type        = string
  description = "Microsoft Entra ID Group for AVD users"
}

variable "rdsh_count" {
  description = "Number of AVD machines to deploy"
}

variable "prefix" {
  type        = string
  description = "Prefix of the name under 5 characters"
  validation {
    condition     = length(var.prefix) < 5 && lower(var.prefix) == var.prefix
    error_message = "The prefix value must be lowercase and < 4 chars."
  }
}

variable "vm_size" {
  description = "Size of the machine to deploy"
}

variable "local_admin_username" {
  type        = string
  description = "local admin username"
}

variable "image_name" {
  type        = string
  description = "Name of the custom image to use"
}

variable "gallery_name" {
  type        = string
  description = "Name of the shared image gallery name"
}

variable "image_rg" {
  type        = string
  description = "Image Gallery resource group"
}

/*variable "sku" {
  type        = string
  description = "SKU of the image"
}

variable "offer" {
  type        = string
  description = "Offer of the image"
}

variable "publisher" {
  type        = string
  description = "Publisher of the image"
}*/

# Create a storage allow list of IP Addresses
variable "allow_list_ip" {
  type        = list(string)
  description = "List of allowed IP Addresses"
}

variable "hub_subscription_id" {
  type        = string
  description = "Hub Subscription id"
}

variable "spoke_subscription_id" {
  type        = string
  description = "Spoke Subscription id"
}

variable "pvlink_subscription_id" {
  type        = string
  description = "File privatelink subscription id"
}

variable "avdshared_subscription_id" {
  type        = string
  description = "Spoke Subscription id"
}

variable "host_pool_log_categories" {
  description = "value of the log categories to be enabled for the host pool"
}

variable "dag_log_categories" {
  description = "value of the log categories to be enabled for the host pool"
}

variable "ws_log_categories" {
  description = "value of the log categories to be enabled for the host pool"
}

variable "next_hop_ip" {
  type        = string
  description = "Next hop IP address"
}

variable "fw_policy" {
  type        = string
  description = "Name of the firewall policy"
}

variable "hub_dns_zone_rg" {
  description = "The resource group for the hub DNS zone"
}

variable "enable_telemetry" {
  type        = bool
  default     = true
  description = <<DESCRIPTION
This variable controls whether or not telemetry is enabled for the module.
For more information see https://aka.ms/avm/telemetry.
If it is set to false, then no telemetry will be collected.
DESCRIPTION
}
