##############  Modify the following variables to match your environment by replacing the values in quotes #####################
avdLocation               = "uksouth"                                   # change to your Azure region
prefix                    = "poc1"                                      # change to your prefix 4 characters (letters and numbers only)
environment               = "dev"                                       # change to your environment (development, test, production)
local_admin_username      = "localadmin"                                # Your AVD VM local Windows administrator login username (administrator is not allowed)
ou_path                   = "OU=avdSync,DC=clgtestenv,DC=live"          # optional 
vm_size                   = "Standard_D2s_v5"                           # Session host compute 
vnet_range                = ["10.40.0.0/16"]                            # change to your cidr for the avd spoke vnet to be created
subnet_range              = ["10.40.0.0/25"]                            # change to your cidr for the avd spoke subnet to be created
pesubnet_range            = ["10.40.0.192/27"]                          # change to your cider for avd spoke private endpoint subnet to be created
allow_list_ip             = ["172.167.2.165"]                           # optional for access to browswer resources with private endpoint you can add your IP address to allowlist
dns_servers               = ["10.10.1.4"]                               # optional if you want to use your own DNS servers
next_hop_ip               = "10.10.1.4"                                 # next hop ip address for route table
netbios_domain_name       = "clgtestenv"                                # netbios domain name
domain_guid               = "7e6043ca-4e1c-4ceb-a7b7-d0be599b8153"      # domain guid
domain_sid                = "S-1-5-21-1141181145-3004195110-3083998055" # domain sid
user_group_name           = "AVD Users"                                 # user group must pre-created on your AD server and sync to Azure AD
domain_name               = "clgtestenv.live"                           # your on-perm AD server domain name 
domain_user               = "craig"                                     # do not include domain name as this is appended
rdsh_count                = 1                                           # Number of session host vm to deploy
image_name                = "win11-golden-image"                        # custom image name
image_rg                  = "customManagedImage-rg"                     # resource group for custom image and image gallery
gallery_name              = "win11GoldenImages"                         # azure compute gallery name for custom image
hub_vnet                  = "fw_vn_01"                                  # hub connectivity vnet name 
hub_connectivity_rg       = "avd-vnet-rg"                               # hub connectivity subscription network resource group
hub_dns_zone_rg           = "avd-vnet-rg"                               # private DNS zones resource group name
identity_rg               = "avd-demo-rg"                               # identity subscription resource group
identity_vnet             = "avdvnet"                                   # identity subscription vnet name
fw_policy                 = "avdfw01-pol"                               # firewall policy for AVD assumes that firewall is already deployed in hub subscription
spoke_subscription_id     = "40dd9578-4f71-4966-bb13-438775960067"      # subscription where AVD resources will be deployed
hub_subscription_id       = "40dd9578-4f71-4966-bb13-438775960067"      # subscription where hub resources are deployed (If you are using a single subscription for hub and spoke, use the same subscription id as spoke_subscription_id)
identity_subscription_id  = "40dd9578-4f71-4966-bb13-438775960067"      # subscription where identity resources are deployed (If you are using a single subscription for hub and spoke, use the same subscription id as spoke_subscription_id)
avdshared_subscription_id = "40dd9578-4f71-4966-bb13-438775960067"      # optional subscription where shared resources are deployed (If you are using a single subscription for hub and spoke, use the same subscription id as spoke_subscription_id)
rg_terraformNetwork       = "avd-vnet-rg"                               # resource group for terraform subnet
vnet_terraform            = "fw_vn_01"                                  # vnet name for terraform subnet
snet_terraform            = "Management"                                # subnet name for terraform subnet

## Session host Image options
# Marketplace Image
#publisher = "MicrosoftWindowsDesktop"
#offer     = "Windows-11"
#sku       = "win11-23h2-avd"
# Custom Image uncomment the following lines and comment the above lines to use custom image
#image_rg                  = "rg-image-resources"                   # resource group for custom image and image gallery
#gallery_name              = "avdgallery"                           # azure compute gallery name for custom image
#image_name                = "avdImage-win11-23h2-avd-m365"         # custom image name

############## Do not modify below this line unless you want to change naming convention#####################
# Resource Groups
rg_shared_name = "shared-resources" #output rg-avd-<Azure Region>-<prefix>-shared-resources
rg_network     = "network"          #rg-avd-<Azure Region>-<prefix>-network
rg_stor        = "storage"          #rg-avd-<Aazure Region>-<prefix>-storage
rg_pool        = "pool-compute"     #rg-avd-<Azure Region>-<prefix>-pool-compute
rg_so          = "service-objects"  #rg-avd-<Azure Region>-<prefix>-service-objects
rg_avdi        = "monitoring"       #rg-avd-<Azure Region>-<prefix>-avdi

# Azure Virtual Desktop Objects
## Host Pool Objects
hostpool     = "vdpool"  #vdpool-<azure region>-<prefix> multi-session host pool
personalpool = "vdppool" #vdpool-<azure region>-<prefix> personal host pool
raghostpool  = "vdrpool" #vdpool-<azure region>-<prefix> remote app group host pool

## Workspace Objects
workspace    = "vdws"  #vdmws-<azure region>-<prefix>-<nnn> AVD workspace for multi-session host pool
pworkspace   = "vdpws" #vdpws-<azure region>-<prefix>-<nnn> AVD workspace for personal host pool
ragworkspace = "vdrws" #vdrws-<azure region>-<prefix>-<nnn> AVD workspace for remote app group host pool

## Application Group Objects
pag = "vpag" #AVD personal pool desktop application group
dag = "vdag" #vdag-desktop-<azure region>-<prefix>-<nnn> AVD mulit-session pool desktop application group 
rag = "vrag" #vdag-rapp-<azure region>-<prefix>-<nnn> AVD remote application pool desktop application group

## Scaling Plan Objects
scplan = "vdscaling" #avd-<location>-<prefix>-scaling-plan

# Network Objects
rt     = "route-avd"  #route-avd-<azure region>-<prefix>-<nnn> Route Table
nsg    = "nsg-avd"    #nsg-avd-<azure region>-<prefix>-<nnn> Network Security Group
vnet   = "vnet-avd"   #vnet-avd-<azure region>-<prefix>-<nnn> Virtual Network
snet   = "snet-avd"   #snet-avd-<azure region>-<prefix>-<nnn> Subnet
pesnet = "pesnet-avd" #snet-avd-<azure region>-<prefix>-<nnn> Private Endpoint Subnet
