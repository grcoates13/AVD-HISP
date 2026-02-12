# Subscription ID
subscription_id = "6029a58d-3d05-4787-ba1f-9ead7fe08aef"

# Enable telemetry
enable_telemetry = true

# Name for the data collection rule
name = "dcr-avdhost-monitoring"

# Resource group name for monitoring
monitor_data_collection_rule_resource_group_name = "rg-avd-hisp-prd-uks-monitoring"

# Location for the data collection rule
monitor_data_collection_rule_location = "uksouth"

# Name for the data collection rule
monitor_data_collection_rule_name = "hisp-uks-avdinsights"

# Target resource ID for the data collection rule association
monitor_data_collection_rule_association_target_resource_id = "/subscriptions/6029a58d-3d05-4787-ba1f-9ead7fe08aef/resourceGroups/rg-avd-hisp-prd-uks-hostpool/providers/Microsoft.Compute/virtualMachines/avd-vm-hisp-1"

# Resource group name
resource_group_name = "rg-avd-hisp-prd-uks-monitoring"

# Target resource ID
target_resource_id = "/subscriptions/6029a58d-3d05-4787-ba1f-9ead7fe08aef/resourceGroups/rg-avd-hisp-prd-uks-hostpool/providers/Microsoft.Compute/virtualMachines/avd-vm-hisp-1"

# Data sources for the data collection rule
monitor_data_collection_rule_data_flow = [
  {
    destinations = ["log_analytics_workspace"]
    streams      = ["Microsoft-Perf", "Microsoft-Event"]
  }
]

# Destinations for the data collection rule
monitor_data_collection_rule_destinations = {
  log_analytics = {
    name                  = "log_analytics_workspace"
    workspace_resource_id = "/subscriptions/6029a58d-3d05-4787-ba1f-9ead7fe08aef/resourcegroups/rg-avd-hisp-prd-uks-monitoring/providers/microsoft.operationalinsights/workspaces/logavdprduks"
  }
}
