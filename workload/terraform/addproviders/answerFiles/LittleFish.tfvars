# This file contains the variables that are used to configure the provider block in the main.tf file.

############## ONLY modify the following variables by replacing the values in quotes #####################

friendly_name        = "Little Fish"          # Set a friendly name for the Virtual Desktop Application Group and Host pool.
local_admin_username = "lcladmlit"            # Your AVD VM local Windows administrator login username (administrator is not allowed)
user_group_name      = "User-SG-AVD-HISP-LIT" # user group must be pre-created on your AD server and sync'd to Microsoft Entra ID
subnet_range         = ["10.11.24.16/28"]     # Set the cidr block for the New Providers AVD subnet range fslogix_share_name   = "fsl-user-profiles-???" # Name of the FSLogix share
hisp_abbreviation    = "lit"                  # Abbreviation for the HISP name (3 characters only)
vm_size              = "Standard_E16s_v5"     # Session host compute SKU

############################################################################################################
###################  DO NOT MODIFY ANY OF THE VARIABLES FROM THIS POINT ONWARDS ############################
############################################################################################################

##############  Modify the following variables to match your environment by replacing the values in quotes #####################
avdLocation           = "uks"                                  # change to your Azure region
prefix                = "hisp"                                 # change to your prefix 4 characters (letters and numbers only)
environment           = "prd"                                  # change to your environment (development, test, production)
allow_list_ip         = ["20.49.138.240"]                      # optional for access to browser resources with private endpoint you can add your IP address to allowlist
rdsh_count            = 2                                      # Number of session host vms to deploy
image_name            = "hispwin1124h2"                        # custom image name
image_rg              = "rg-avd-hisp-prd-uks-images"           # resource group for custom image and image gallery
gallery_name          = "avd_hisp_prd_uks_gallery"             # azure compute gallery name for custom image
hub_connectivity_rg   = "az-uks-plt-vwan-rg"                   # hub connectivity subscription network resource group
hub_privatelink_rg    = "az-uks-plt-vn-rg"                     # hub network resource group for private dns link
spoke_subscription_id = "6029a58d-3d05-4787-ba1f-9ead7fe08aef" # subscription where AVD resources will be deployed
hub_subscription_id   = "655c568d-3abd-4502-9cbd-5efc9aab90fa" # subscription where hub resources are deployed (If you are using a single subscription for hub and spoke, use the same subscription id as spoke_subscription_id)
keyvault_name         = "kv-avd-hisp-0fny"                     # Name of the existing Keyvault where the VM password will be stored 

##################### Naming convention #####################
# Resource Groups
rg_network = "network"         #rg-avd-<prefix>-<environment>-<azure region>-network
rg_stor    = "storage"         #rg-avd-<prefix>-<environment>-<azure region>-storage
rg_pool    = "hostpool"        #rg-avd-<prefix>-<environment>-<azure region>-hostpool
rg_so      = "service-objects" #rg-avd-<prefix>-<environment>-<azure region>-service-objects
rg_avdi    = "monitoring"      #rg-avd-<prefix>-<environment>-<azure region>-monitoring

# Azure Virtual Desktop Objects
## Host Pool Objects
hostpool = "mshp" #mhp-<prefix>-<environment>-<azure region> multi-session host pool

## Workspace Objects
workspace = "msws" #mws-<azure region>-<prefix>-<nnn> AVD workspace for multi-session host pool

## Application Group Objects
dag = "msag" #vdag-desktop-<azure region>-<prefix>-<nnn> AVD multi-session pool desktop application group 

## Scaling Plan Objects
scplan = "scplan" #scplan-<prefix>-<environment>-<azure region>-<nn> AVD scaling plan

# Network Objects
nsg    = "avd-nsg"    #avd-nsg-<azure region>-<prefix>-<randomString> Network Security Group
vnet   = "avd-vnet"   #avd-vnet-<azure region>-<prefix> Virtual Network
snet   = "avd-snet"   #avd-snet-<azure region>-<prefix>-<randomString> Subnet
pesnet = "avd-pesnet" #avd-psnet-<azure region>-<prefix>-<nnn> Private Endpoint Subnet
