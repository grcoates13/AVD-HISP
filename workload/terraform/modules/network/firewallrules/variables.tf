variable "avdLocation" {
  description = "The Azure region."
}
variable "prefix" {
  type        = string
  description = "Prefix of the name of the AVD resources"
}

variable "avd_hostpool_network_address_space" {
  type        = string
  description = "The address space of the AVD hostpool network"

}

variable "fw_policy" {
  type        = string
  description = "Name of the firewall policy"
}

variable "hub_connectivity_rg" {
  type        = string
  description = "The resource group for the hub connectivity resources"
}

variable "hub_subscription_id" {
  type        = string
  description = "Hub Subscription id"
}

variable "tags" {
  type = map(any)
  default = {
    environment = "prd"
  }
}
