##############  Modify the following variables to match your environment by replacing the values in quotes #####################
avdLocation               = "uks"                                  # change to your Azure region
prefix                    = "hisp"                                 # change to your prefix 4 characters (letters and numbers only)
environment               = "prd"                                  # change to your environment (development, test, production)
local_admin_username      = "localadmin"                           # Your AVD VM local Windows administrator login username (administrator is not allowed)
vm_size                   = "Standard_D2s_v5"                      # Session host compute 
vnet_range                = ["10.11.24.0/23"]                      # change to your cidr for the avd spoke vnet to be created
subnet_range              = ["10.11.24.0/28"]                      # change to your cidr for the avd spoke subnet to be created
pesubnet_range            = ["10.11.25.240/28"]                    # change to your cider for avd spoke private endpoint subnet to be created
allow_list_ip             = ["20.49.138.240"]                      # optional for access to browswer resources with private endpoint you can add your IP address to allowlist
dns_servers               = ["168.63.129.16"]                      # optional if you want to use your own DNS servers
next_hop_ip               = "10.11.127.132"                        # next hop ip address for route table
user_group_name           = "User-SG-AVD-HISPS"                    # user group must pre-created on your AD server and sync to Microsoft Entra ID
rdsh_count                = 1                                      # Number of session host vm to deploy
image_name                = "hispwin1124h2"                        # custom image name
image_rg                  = "rg-avd-hisp-prd-uks-images"           # resource group for custom image and image gallery
gallery_name              = "avd_hisp_prd_uks_gallery"             # azure compute gallery name for custom image
hub_name                  = "az-uks-plt-vhub"                      # virtual hub name for peering the spoke vnet. 
hub_connectivity_rg       = "az-uks-plt-vwan-rg"                   # hub connectivity subscription network resource group
hub_dns_zone_rg           = "az-uks-plt-vn-rg"                     # private DNS zones resource group name
pvlink_rg                 = "az-uks-app-npd-vn-rg"                 # Name of the Resource group in which the existing file private dns zone is created.
fw_policy                 = "az-uks-vhub-fw-pol"                   # firewall policy for AVD assumes that firewall is already deployed in hub subscription
spoke_subscription_id     = "6029a58d-3d05-4787-ba1f-9ead7fe08aef" # subscription where AVD resources will be deployed
hub_subscription_id       = "655c568d-3abd-4502-9cbd-5efc9aab90fa" # subscription where hub resources are deployed (If you are using a single subscription for hub and spoke, use the same subscription id as spoke_subscription_id)
pvlink_subscription_id    = "97cfa2cb-cf64-44aa-96ab-94e34ad65b74" # subscription where identity resources are deployed (If you are using a single subscription for hub and spoke, use the same subscription id as spoke_subscription_id)
avdshared_subscription_id = "6029a58d-3d05-4787-ba1f-9ead7fe08aef" # optional subscription where shared resources are deployed (If you are using a single subscription for hub and spoke, use the same subscription id as spoke_subscription_id)
rg_terraformNetwork       = "az-uks-plt-vn-rg"                     # resource group for terraform subnet
vnet_terraform            = "az-uks-plt-vn"                        # vnet name for terraform subnet
snet_terraform            = "az-uks-plt-man-vs"                    # subnet name for terraform subnet
domain_guid               = "f8510710-fb88-4b9d-9295-790803c15c8f" # Onpremise domain guid for enabling the Microsoft Entra Kerberos functionality on the FSLogix Storage Account.
domain_name               = "supplychain"                          # Onpremise domain name for enabling the Microsoft Entra Kerberos functionality on the FSLogix Storage Account.
#intune_mdm_id             = "7f0d9978-eb2a-4974-88bd-f22a3006fe17" # itunes mdm id adding the vm to itune for management

##################### Naming convention #####################
# Resource Groups
rg_shared_name = "shared-resources" #output rg-avd-<Azure Region>-<prefix>-shared-resources
rg_network     = "network"          #rg-avd-<prefix>-<environment>-<azure region>-network
rg_stor        = "storage"          #rg-avd-<prefix>-<environment>-<azure region>-storage
rg_pool        = "hostpool"         #rg-avd-<prefix>-<environment>-<azure region>-hostpool
rg_so          = "service-objects"  #rg-avd-<prefix>-<environment>-<azure region>-service-objects
rg_avdi        = "monitoring"       #rg-avd-<prefix>-<environment>-<azure region>-monitoring

# Azure Virtual Desktop Objects
## Host Pool Objects
hostpool     = "mshp" #mhp-<prefix>-<environment>-<azure region> multi-session host pool
personalpool = "php"  #php-<prefix>-<environment>-<azure region> personal host pool
raghostpool  = "rhp"  #rhp-<prefix>-<environment>-<azure region> remote app group host pool

## Workspace Objects
workspace    = "msws" #mws-<azure region>-<prefix>-<nnn> AVD workspace for multi-session host pool
pworkspace   = "pws"  #pws-<azure region>-<prefix>-<nnn> AVD workspace for personal host pool
ragworkspace = "rws"  #rws-<azure region>-<prefix>-<nnn> AVD workspace for remote app group host pool

## Application Group Objects
pag = "pag"  #AVD personal pool desktop application group
dag = "msag" #vdag-desktop-<azure region>-<prefix>-<nnn> AVD mulit-session pool desktop application group 
rag = "rag"  #vdag-rapp-<azure region>-<prefix>-<nnn> AVD remote application pool desktop application group

## Diagnostic Settings for AVD Insights
host_pool_log_categories = ["Checkpoint", "Management", "Connection", "HostRegistration", "AgentHealthStatus", "NetworkData", "SessionHostManagement", "ConnectionGraphicsData", "Error"]
dag_log_categories       = ["Checkpoint", "Management", "Error"]
ws_log_categories        = ["Checkpoint", "Management", "Error", "Feed"]

## Scaling Plan Objects
scplan = "scplan" #scplan-<prefix>-<environment>-<azure region>-<nn> AVD scaling plan

# Network Objects
rt     = "avd-rt"     #avd-rt-<azure region>-<prefix>-<nnn> Route Table
nsg    = "avd-nsg"    #avd-nsg-<azure region>-<prefix>-<nnn> Network Security Group
vnet   = "avd-vnet"   #avd-vnet-<azure region>-<prefix>-<nnn> Virtual Network
snet   = "avd-snet"   #avd-snet-<azure region>-<prefix>-<nnn> Subnet
pesnet = "avd-pesnet" #avd-psnet-<azure region>-<prefix>-<nnn> Private Endpoint Subnet
