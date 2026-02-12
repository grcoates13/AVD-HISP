data "azurerm_firewall_policy" "fw_policy" {
  name                = var.fw_policy
  resource_group_name = var.hub_connectivity_rg
  provider            = azurerm.hub
}

resource "azurerm_firewall_policy_rule_collection_group" "fw_policy_rule_collection_group" {
  name               = "fwpol-avd-${var.prefix}-rcg"
  firewall_policy_id = data.azurerm_firewall_policy.fw_policy.id
  priority           = 100
  provider           = azurerm.hub

  depends_on = [
    data.azurerm_firewall_policy.fw_policy
  ]

  ### Required Network Rules for AVD
  network_rule_collection {
    name     = "AVD-Network-Rule-Collection"
    priority = 100
    action   = "Allow"
    rule {
      name                  = "FSLogixShares"
      protocols             = ["Any"]
      source_addresses      = ["10.11.24.0/23", "10.11.25.244"]
      destination_addresses = ["10.11.24.0/23", "10.11.25.244"]
      destination_ports     = ["*"]
    }
    rule {
      name                  = "Service Traffic"
      protocols             = ["TCP"]
      source_addresses      = [var.avd_hostpool_network_address_space]
      destination_addresses = ["WindowsVirtualDesktop"]
      destination_ports     = ["443"]
    }
    rule {
      name                  = "Agent Traffic (1)"
      protocols             = ["TCP"]
      source_addresses      = [var.avd_hostpool_network_address_space]
      destination_addresses = ["AzureMonitor"]
      destination_ports     = ["443"]
    }
    rule {
      name              = "Agent Traffic (2)"
      protocols         = ["TCP"]
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["gcs.prod.monitoring.core.windows.net"]
      destination_ports = ["443"]
    }
    rule {
      name                  = "Azure Marketplace"
      protocols             = ["TCP"]
      source_addresses      = [var.avd_hostpool_network_address_space]
      destination_addresses = ["AzureFrontDoor.Frontend"]
      destination_ports     = ["443"]
    }
    rule {
      name              = "Windows Activation"
      protocols         = ["TCP"]
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["kms.core.windows.net"]
      destination_ports = ["1688"]
    }
    rule {
      name              = "Azure Windows Activation"
      protocols         = ["TCP"]
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["azkms.core.windows.net"]
      destination_ports = ["1688"]
    }
    rule {
      name              = "Auth to Msft Online Services"
      protocols         = ["TCP"]
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["login.microsoftonline.com	"]
      destination_ports = ["443"]
    }
    rule {
      name              = "Agent and SxS Stack Updates"
      protocols         = ["TCP"]
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["mrsglobalsteus2prod.blob.core.windows.net"]
      destination_ports = ["443"]
    }
    rule {
      name              = "Azure Portal Support"
      protocols         = ["TCP"]
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["wvdportalstorageblob.blob.core.windows.net"]
      destination_ports = ["443"]
    }
    rule {
      name                  = "Azure Instance Metadata Service Endpoint"
      protocols             = ["TCP"]
      source_addresses      = [var.avd_hostpool_network_address_space]
      destination_addresses = ["169.254.169.254"]
      destination_ports     = ["80"]
    }
    rule {
      name                  = "Session Host Health Monitoring"
      protocols             = ["TCP"]
      source_addresses      = [var.avd_hostpool_network_address_space]
      destination_addresses = ["168.63.129.16"]
      destination_ports     = ["80"]
    }
    rule {
      name              = "Cert CRL OneOCSP"
      protocols         = ["TCP"]
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["oneocsp.microsoft.com"]
      destination_ports = ["80"]
    }
    rule {
      name              = "Cert CRL MicrosoftDotCom"
      protocols         = ["TCP"]
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["www.microsoft.com"]
      destination_ports = ["80"]
    }
    rule {
      name              = "NTP"
      protocols         = ["TCP", "UDP"]
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["time.windows.com"]
      destination_ports = ["123"]
    }
    rule {
      name              = "SigninToMSOL365"
      protocols         = ["TCP"]
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["login.windows.net"]
      destination_ports = ["443"]
    }
    rule {
      name              = "DetectOSconnectedToInternet"
      protocols         = ["TCP"]
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["www.msftconnecttest.com"]
      destination_ports = ["443"]
    }
    rule {
      name                  = "RDP Shortpath Server Endpoint"
      protocols             = ["UDP"]
      source_addresses      = [var.avd_hostpool_network_address_space]
      destination_addresses = ["*"]
      destination_ports     = ["49152-65535"]
    }
    rule {
      name                  = "STUN/TURN UDP"
      protocols             = ["UDP"]
      source_addresses      = [var.avd_hostpool_network_address_space]
      destination_addresses = ["20.202.0.0/16"]
      destination_ports     = ["3478"]
    }
    rule {
      name                  = "STUN/TURN TCP"
      protocols             = ["TCP", "UDP"]
      source_addresses      = [var.avd_hostpool_network_address_space]
      destination_addresses = ["20.202.0.0/16"]
      destination_ports     = ["443"]
    }
  }

  ### Required Application Rules for AVD
  application_rule_collection {
    name     = "AVD-Application-Rule-Collection"
    priority = 150
    action   = "Allow"

    rule {
      name = "MicrosoftOnlineServices"
      protocols {
        type = "Https"
        port = 443
      }
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["login.windows.net"]
    }
    rule {
      name = "ConnectionTestSessionHost"
      protocols {
        type = "Http"
        port = 80
      }
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["www.msftconnecttest.com"]
    }
    rule {
      name = "TelemetryService"
      protocols {
        type = "Https"
        port = 443
      }
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["*.events.data.microsoft.com"]
    }
    rule {
      name = "UpdatesforOneDrive"
      protocols {
        type = "Https"
        port = 443
      }
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["*.sfx.ms"]
    }
    rule {
      name = "WindowsUpdate"
      protocols {
        type = "Https"
        port = 443
      }
      source_addresses      = [var.avd_hostpool_network_address_space]
      destination_fqdn_tags = ["WindowsUpdate"]
    }
    rule {
      name = "DigitcertCRL"
      protocols {
        type = "Https"
        port = 443
      }
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["*.digicert.com"]
    }
    rule {
      name = "AzureDNSResolution1"
      protocols {
        type = "Https"
        port = 443
      }
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["*.azure-dns.com"]
    }
    rule {
      name = "AzureDNSresolution2"
      protocols {
        type = "Https"
        port = 443
      }
      source_addresses  = [var.avd_hostpool_network_address_space]
      destination_fqdns = ["*.azure-dns.net"]
    }
    rule {
      name = "WindowsDiagnostics"
      protocols {
        type = "Https"
        port = 443
      }
      source_addresses      = [var.avd_hostpool_network_address_space]
      destination_fqdn_tags = ["WindowsDiagnostics"]
    }
  }
}
