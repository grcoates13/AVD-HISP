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

variable "dns_servers" {
  type        = list(string)
  description = "DNS servers for the VNet"
}

variable "rg_network" {
  type        = string
  description = "Name of the Resource group in which to deploy network resources"
}

/*variable "identity_rg" {
  type        = string
  description = "Name of the Resource group in which to identity resources are deployed"
}

variable "identity_vnet" {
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

variable "nsg" {
  type        = string
  description = "Name of the nsg"
}

variable "rt" {
  type        = string
  description = "Name of the route table"
}
variable "vnet_range" {
  type        = list(string)
  description = "Address range for deployment VNet"
}
variable "subnet_range" {
  type        = list(string)
  description = "Address range for session host subnet"
}

variable "pesubnet_range" {
  type        = list(string)
  description = "Address range for private endpoints subnet"
}
variable "prefix" {
  type        = string
  description = "Prefix of the name of the AVD resources"
}

variable "next_hop_ip" {
  type        = string
  description = "Next hop IP address"
}

variable "fw_policy" {
  type        = string
  description = "Name of the firewall policy"
}

variable "tags" {
  type = map(any)
  default = {
    environment = "prd"
  }
}

variable "hub_connectivity_rg" {
  type        = string
  description = "The resource group for AD VM"
}

/*variable "hub_vnet" {
  type        = string
  description = "Name of vwan hub"
}*/

variable "hub_subscription_id" {
  type        = string
  description = "Hub Subscription id"
}

variable "spoke_subscription_id" {
  type        = string
  description = "Spoke Subscription id"
}

/*variable "identity_subscription_id" {
  type        = string
  description = "Identity Subscription id"
}*/
