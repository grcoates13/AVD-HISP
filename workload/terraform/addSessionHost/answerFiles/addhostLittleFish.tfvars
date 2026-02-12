# This file contains the variables that are used to configure the provider block in the main.tf file.

############## ONLY modify the following variables by replacing the ??? values in between the quotes #####################

friendly_name            = "Little Fish"      # Set a friendly name for the Virtual Desktop Application Group and Host pool.(Eg: The providers name)
local_admin_username     = "lcladmlit"        # Your AVD VM local Windows administrator login username (administrator is not allowed)
hisp_abbreviation        = "lit"              # Abbreviation for the HISP name (3 characters only)
vm_size                  = "Standard_E16s_v5" # Session host compute SKU
random_string            = "cjm9"             # This will be the last 4 random digits appended to the previous deployed resources.
offset                   = "3"                # Offset the number for the host resources. eg: 1,2 are already used, so start at 3.
rdsh_count               = 1                  # Number of session host vms to deploy
maximum_sessions_allowed = 25                 # Maximum number of sessions allowed per session host VM. Default is 16. Set according to the existing host pool.

##### Custom RDP properties for the session host VM/s. #####
custom_rdp_properties = "drivestoredirect:s:;audiomode:i:0;videoplaybackmode:i:1;redirectclipboard:i:1;redirectprinters:i:0;devicestoredirect:s:;redirectcomports:i:0;redirectsmartcards:i:0;usbdevicestoredirect:s:;enablecredsspsupport:i:1;use multimon:i:0;redirectwebauthn:i:0;enablerdsaadauth:i:1;autoreconnection enabled:i:0;audiocapturemode:i:1;encode redirected video capture:i:1;camerastoredirect:s:*;redirectlocation:i:0;screen mode id:i:1;smart sizing:i:1;dynamic resolution:i:1;bandwidthautodetect:i:0;networkautodetect:i:0;compression:i:1;redirected video capture encoding quality:i:0"

############################################################################################################
###################  DO NOT MODIFY ANY OF THE VARIABLES FROM THIS POINT ONWARDS ############################
############################################################################################################
avdLocation           = "uks"                                  # change to your Azure region
prefix                = "hisp"                                 # change to your prefix 4 characters (letters and numbers only)
environment           = "prd"                                  # change to your environment (development, test, production)
image_name            = "hispwin1124h2"                        # custom image name
image_rg              = "rg-avd-hisp-prd-uks-images"           # resource group for custom image and image gallery
gallery_name          = "avd_hisp_prd_uks_gallery"             # azure compute gallery name for custom image
spoke_subscription_id = "6029a58d-3d05-4787-ba1f-9ead7fe08aef" # subscription where AVD resources will be deployed
hub_subscription_id   = "655c568d-3abd-4502-9cbd-5efc9aab90fa" # subscription where hub resources are deployed (If you are using a single subscription for hub and spoke, use the same subscription id as spoke_subscription_id)
keyvault_name         = "kv-avd-hisp-0fny"                     # Name of the existing Keyvault where the VM password will be stored 

##################### Naming convention #####################
# Resource Groups
rg_network = "network"         #rg-avd-<prefix>-<environment>-<azure region>-network
rg_pool    = "hostpool"        #rg-avd-<prefix>-<environment>-<azure region>-hostpool
rg_so      = "service-objects" #rg-avd-<prefix>-<environment>-<azure region>-service-objects
rg_avdi    = "monitoring"      #rg-avd-<prefix>-<environment>-<azure region>-monitoring

##################### Azure Virtual Desktop Objects #####################
## Host Pool Objects
hostpool = "mshp" #mhp-<prefix>-<environment>-<azure region> multi-session host pool

## Scaling Plan Objects
scplan = "scplan" #scplan-<prefix>-<environment>-<azure region>-<nn> AVD scaling plan

# Network Objects
vnet = "avd-vnet" #avd-vnet-<azure region>-<prefix> Virtual Network
snet = "avd-snet" #avd-snet-<azure region>-<prefix>-<randomString> Subnet
