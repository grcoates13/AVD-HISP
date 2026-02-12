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

variable "random_string" {
  type = string
  description = "The last 4 random digits appended to the previous deployed resources."
}

variable "offset" {
  type        = string
  description = "Offset the number for the host resources. eg: 1,2 are already used, so start at 3."
  default = "3"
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

variable "snet" {
  type        = string
  description = "Name of new provider subnet"
}

variable "vnet" {
  type        = string
  description = "Name of the existing avd vnet where the new provider subnet will be created."
}

variable "rg_so" {
  type        = string
  description = "Name of the Resource group in which to deploy service objects"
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

variable "custom_rdp_properties" {
  description = "values for custom rdp properties"
  type        = string
}

variable "maximum_sessions_allowed" {
  description = "Maximum number of sessions allowed per session host"
  type        = number
  default     = 16
}