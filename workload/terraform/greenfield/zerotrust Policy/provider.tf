terraform {
  # In modules we should only specify the min version
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
    }
  }
}

provider "azurerm" {
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }
  subscription_id = "6029a58d-3d05-4787-ba1f-9ead7fe08aef"
}

