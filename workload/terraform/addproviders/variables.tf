variable "avdLocation" {
  description = "Location of the resource group."
}

variable "prefix" {
  description = "Prefix for all resources."
}

variable "environment" {
  type        = string
  description = "Environment name sets the type of environment (Development (dev), Test (test), Production (prod)) that will be deployed, this information will be use as part of the resources naming."
}

variable "friendly_name" {
  type        = string
  description = "Set a friendly name for the Virtual Desktop Application Group. Provide the vendor companies name."
}

variable "fslogix_vhd_share_name" {
  type        = string
  description = "Name of the FSLogix share that contains the VHD profiles"
  default = "fsl-vhd-profiles"
}

variable "fslogix_365_share_name" {
  type        = string
  description = "Name of the FSLogix share that contains the Office 365 profiles"
  default = "fsl-365-profiles"
}

variable "hisp_abbreviation" {
  type        = string
  description = "Abbreviation for the HISP name"
  
}
variable "hub_subscription_id" {
  description = "Subscription ID of the hub."
}

variable "spoke_subscription_id" {
  type        = string
  description = "Spoke Subscription id"
}

variable "hub_connectivity_rg" {
  description = "Resource group of the hub vwan resources."
}

variable "hub_privatelink_rg" {
  description = "Resource group of the hub network resources and private dns zones."
}

/*variable "fw_policy" {
  description = "Firewall policy name."
}*/

variable "snet" {
  type        = string
  description = "Name of new provider subnet"
}

variable "subnet_range" {
  description = "Address range for the subnet."
}

variable "vnet" {
  type        = string
  description = "Name of the existing avd vnet where the new provider subnet will be created."
}

variable "pesnet" {
  type        = string
  description = "Name of private endpoint subnet"
}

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

variable "rdsh_count" {
  description = "Number of AVD machines to deploy"
}

variable "vm_size" {
  description = "Size of the machine to deploy"
}

variable "local_admin_username" {
  type        = string
  description = "local admin username"
}

variable "image_rg" {
  type        = string
  description = "Image Gallery resource group"
}

variable "allow_list_ip" {
  type        = list(string)
  description = "List of allowed IP Addresses"
}

variable "gallery_name" {
  type        = string
  description = "Name of the shared image gallery name"
}

variable "image_name" {
  type        = string
  description = "Name of the custom image to use"
}

variable "hostpool" {
  type        = string
  description = "Name of the Azure Virtual Desktop host pool"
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

variable "scplan" {
  type        = string
  description = "Name of the session host scaling plan"
}

variable "user_group_name" {
  type        = string
  description = "Microsoft Entra ID Group for AVD users"
}

variable "dag" {
  type        = string
  description = "Name of the Azure Virtual Desktop desktop application group"
}

variable "workspace" {
  type        = string
  description = "Name of the Azure Virtual Desktop workspace"
}

variable "nsg" {
  type        = string
  description = "Name of the nsg"
}

variable "keyvault_name" {
  type        = string
  description = "Name of the existing AVD keyvault"
}

variable "location_acronyms" {
  description = "Mapping of location acronyms to full Azure location names"
  type        = map(string)
  default = {
    "uks" = "uksouth",
    "ukw" = "ukwest"
  }
}
