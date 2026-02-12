targetScope = 'subscription'

@sys.description('Existing Azure log analytics workspace.')
param logAnalytics string = '/subscriptions/6029a58d-3d05-4787-ba1f-9ead7fe08aef/resourceGroups/rg-avd-hisp-prd-uks-monitoring/providers/Microsoft.OperationalInsights/workspaces/logavdprduks'

@sys.description('Profile name for diagnostic settings.')
param profileName string = 'setbypolicy'

@sys.description('Effect for Network Security Groups Log Analytics.')
param NetworkSecurityGroupsLogAnalyticsEffect string = 'DeployIfNotExists'

@sys.description('Effect for Network NIC Log Analytics.')
param NetworkNICLogAnalyticsEffect string = 'DeployIfNotExists'

@sys.description('Effect for Virtual Network Log Analytics.')
param VirtualNetworkLogAnalyticsEffect string = 'DeployIfNotExists'

@sys.description('Effect for Virtual Machines Log Analytics.')
param VirtualMachinesLogAnalyticsEffect string = 'DeployIfNotExists'

@sys.description('Effect for AVD Scaling Plans Log Analytics.')
param AVDScalingPlansLogAnalyticsEffect string = 'DeployIfNotExists'

@sys.description('Effect for AVD App Groups Log Analytics.')
param AVDAppGroupsLogAnalyticsEffect string = 'DeployIfNotExists'

@sys.description('Effect for AVD Workspace Log Analytics.')
param AVDWorkspaceLogAnalyticsEffect string = 'DeployIfNotExists'

@sys.description('Effect for AVD Host Pools Log Analytics.')
param AVDHostPoolsLogAnalyticsEffect string = 'DeployIfNotExists'

@sys.description('Effect for Azure Files Log Analytics.')
param AzureFilesLogAnalyticsEffect string = 'DeployIfNotExists'

resource policySetDefinition 'Microsoft.Authorization/policySetDefinitions@2021-06-01' = {
  name: 'policy-set-deploy-avd-diagnostics-to-log-analytics'
  properties: {
    policyType: 'Custom'
    displayName: 'Custom - Deploy Diagnostic Settings to AVD Landing Zone'
    description: 'This policy set deploys the configurations of application Azure resources to forward diagnostic logs and metrics to an Azure Log Analytics workspace. See the list of policies of the services that are included'
    metadata: {
      category: 'Monitoring'
    }
    parameters: {
      logAnalytics: {
        type: 'String'
        metadata: {
          description: 'Select Log Analytics workspace from dropdown list. If this workspace is outside of the scope of the assignment you must manually grant "Log Analytics Contributor" permissions (or similar) to the policy assignment\'s principal ID.'
          displayName: 'Log Analytics workspace'
        }
      }
      profileName: {
        type: 'String'
        defaultValue: 'setbypolicy'
        metadata: {
          displayName: 'Profile name'
          description: 'The diagnostic settings profile name'
        }
      }
      NetworkSecurityGroupsLogAnalyticsEffect: {
        type: 'String'
        defaultValue: 'DeployIfNotExists'
        allowedValues: [
          'DeployIfNotExists'
          'Disabled'
        ]
        metadata: {
          displayName: 'Deploy Diagnostic Settings for Network Security Groups to Log Analytics Workspace'
          description: 'Deploys the diagnostic settings for Network Security Groups to stream to a Log Analytics workspace when any Network Security Groups which is missing this diagnostic settings is created or updated. The Policy will set the diagnostic with all metrics and category enabled'
        }
      }
      NetworkNICLogAnalyticsEffect: {
        type: 'String'
        defaultValue: 'DeployIfNotExists'
        allowedValues: [
          'DeployIfNotExists'
          'Disabled'
        ]
        metadata: {
          displayName: 'Deploy Diagnostic Settings for Network Interfaces to Log Analytics Workspace'
          description: 'Deploys the diagnostic settings for Network Interfaces to stream to a Log Analytics workspace when any Network Interfaces which is missing this diagnostic settings is created or updated. The Policy will set the diagnostic with all metrics and category enabled'
        }
      }
      VirtualNetworkLogAnalyticsEffect: {
        type: 'String'
        defaultValue: 'DeployIfNotExists'
        allowedValues: [
          'DeployIfNotExists'
          'Disabled'
        ]
        metadata: {
          displayName: 'Deploy Diagnostic Settings for Virtual Network to Log Analytics Workspace'
          description: 'Deploys the diagnostic settings for Virtual Network to stream to a Log Analytics workspace when any Virtual Network which is missing this diagnostic settings is created or updated. The Policy will set the diagnostic with all metrics and category enabled'
        }
      }
      VirtualMachinesLogAnalyticsEffect: {
        type: 'String'
        defaultValue: 'DeployIfNotExists'
        allowedValues: [
          'DeployIfNotExists'
          'Disabled'
        ]
        metadata: {
          displayName: 'Deploy Diagnostic Settings for Virtual Machines to Log Analytics Workspace'
          description: 'Deploys the diagnostic settings for Virtual Machines to stream to a Log Analytics workspace when any Virtual Machines which is missing this diagnostic settings is created or updated. The Policy will set the diagnostic with all metrics and category enabled'
        }
      }
      AVDScalingPlansLogAnalyticsEffect: {
        type: 'String'
        defaultValue: 'DeployIfNotExists'
        allowedValues: [
          'DeployIfNotExists'
          'Disabled'
        ]
        metadata: {
          displayName: 'Deploy Diagnostic Settings for AVD Scaling Plans to Log Analytics Workspace'
          description: 'Deploys the diagnostic settings for AVD Scaling Plans to stream to a Log Analytics workspace when any application groups which is missing this diagnostic settings is created or updated. The Policy will set the diagnostic with all metrics and category enabled'
        }
      }
      AVDAppGroupsLogAnalyticsEffect: {
        type: 'String'
        defaultValue: 'DeployIfNotExists'
        allowedValues: [
          'DeployIfNotExists'
          'Disabled'
        ]
        metadata: {
          displayName: 'Deploy Diagnostic Settings for AVD Application Groups to Log Analytics Workspace'
          description: 'Deploys the diagnostic settings for AVD Application groups to stream to a Log Analytics workspace when any application groups which is missing this diagnostic settings is created or updated. The Policy will set the diagnostic with all metrics and category enabled'
        }
      }
      AVDWorkspaceLogAnalyticsEffect: {
        type: 'String'
        defaultValue: 'DeployIfNotExists'
        allowedValues: [
          'DeployIfNotExists'
          'Disabled'
        ]
        metadata: {
          displayName: 'Deploy Diagnostic Settings for AVD Workspace to Log Analytics Workspace'
          description: 'Deploys the diagnostic settings for AVD Workspace to stream to a Log Analytics workspace when any Workspace which is missing this diagnostic settings is created or updated. The Policy will set the diagnostic with all metrics and category enabled'
        }
      }
      AVDHostPoolsLogAnalyticsEffect: {
        type: 'String'
        defaultValue: 'DeployIfNotExists'
        allowedValues: [
          'DeployIfNotExists'
          'Disabled'
        ]
        metadata: {
          displayName: 'Deploy Diagnostic Settings for AVD Host pools to Log Analytics Workspace'
          description: 'Deploys the diagnostic settings for AVD Host pools to stream to a Log Analytics workspace when any host pool which is missing this diagnostic settings is created or updated. The Policy will set the diagnostic with all metrics and category enabled'
        }
      }
      AzureFilesLogAnalyticsEffect: {
        type: 'String'
        defaultValue: 'DeployIfNotExists'
        allowedValues: [
          'DeployIfNotExists'
          'Disabled'
        ]
        metadata: {
          displayName: 'Deploy Diagnostic Settings for Azure Files to Log Analytics Workspace'
          description: 'Deploys the diagnostic settings for Azure Files to stream to a Log Analytics workspace when any Azure Files share is missing this diagnostic settings is created or updated. The Policy will set the diagnostic with all metrics and category enabled'
        }
      }
    }
    policyDefinitions: [
      {
        policyDefinitionReferenceId: 'AVDScalingPlansDeployDiagnosticLogDeployLogAnalytics'
        policyDefinitionId: subscriptionResourceId(
          'Microsoft.Authorization/policyDefinitions',
          'Deploy-Diagnostics-AVDScalingPlans'
        )
        parameters: {
          logAnalytics: {
            value: logAnalytics
          }
          effect: {
            value: AVDScalingPlansLogAnalyticsEffect
          }
          profileName: {
            value: profileName
          }
        }
      }
      {
        policyDefinitionReferenceId: 'AVDAppGroupDeployDiagnosticLogDeployLogAnalytics'
        policyDefinitionId: subscriptionResourceId(
          'Microsoft.Authorization/policyDefinitions',
          'Deploy-Diagnostics-AVDAppGroup'
        )
        parameters: {
          logAnalytics: {
            value: logAnalytics
          }
          effect: {
            value: AVDAppGroupsLogAnalyticsEffect
          }
          profileName: {
            value: profileName
          }
        }
      }
      {
        policyDefinitionReferenceId: 'AVDWorkspaceDeployDiagnosticLogDeployLogAnalytics'
        policyDefinitionId: subscriptionResourceId(
          'Microsoft.Authorization/policyDefinitions',
          'Deploy-Diagnostics-AVDWorkspace'
        )
        parameters: {
          logAnalytics: {
            value: logAnalytics
          }
          effect: {
            value: AVDWorkspaceLogAnalyticsEffect
          }
          profileName: {
            value: profileName
          }
        }
      }
      {
        policyDefinitionReferenceId: 'AVDHostPoolsDeployDiagnosticLogDeployLogAnalytics'
        policyDefinitionId: subscriptionResourceId(
          'Microsoft.Authorization/policyDefinitions',
          'Deploy-Diagnostics-AVDHostPools'
        )
        parameters: {
          logAnalytics: {
            value: logAnalytics
          }
          effect: {
            value: AVDHostPoolsLogAnalyticsEffect
          }
          profileName: {
            value: profileName
          }
        }
      }
      {
        policyDefinitionReferenceId: 'NetworkSecurityGroupsDeployDiagnosticLogDeployLogAnalytics'
        policyDefinitionId: subscriptionResourceId(
          'Microsoft.Authorization/policyDefinitions',
          'Deploy-Diagnostics-NetworkSecurityGroups'
        )
        parameters: {
          logAnalytics: {
            value: logAnalytics
          }
          effect: {
            value: NetworkSecurityGroupsLogAnalyticsEffect
          }
          profileName: {
            value: profileName
          }
        }
      }
      {
        policyDefinitionReferenceId: 'NetworkNICDeployDiagnosticLogDeployLogAnalytics'
        policyDefinitionId: subscriptionResourceId(
          'Microsoft.Authorization/policyDefinitions',
          'Deploy-Diagnostics-NIC'
        )
        parameters: {
          logAnalytics: {
            value: logAnalytics
          }
          effect: {
            value: NetworkNICLogAnalyticsEffect
          }
          profileName: {
            value: profileName
          }
        }
      }
      {
        policyDefinitionReferenceId: 'VirtualNetworkDeployDiagnosticLogDeployLogAnalytics'
        policyDefinitionId: subscriptionResourceId(
          'Microsoft.Authorization/policyDefinitions',
          'Deploy-Diagnostics-VirtualNetwork'
        )
        parameters: {
          logAnalytics: {
            value: logAnalytics
          }
          effect: {
            value: VirtualNetworkLogAnalyticsEffect
          }
          profileName: {
            value: profileName
          }
        }
      }
      {
        policyDefinitionReferenceId: 'AzureFilesDeployDiagnosticLogDeployLogAnalytics'
        policyDefinitionId: subscriptionResourceId(
          'Microsoft.Authorization/policyDefinitions',
          'Deploy-Diagnostics-AzureFiles'
        )
        parameters: {
          logAnalytics: {
            value: logAnalytics
          }
          effect: {
            value: AzureFilesLogAnalyticsEffect
          }
          profileName: {
            value: profileName
          }
        }
      }
      {
        policyDefinitionReferenceId: 'VirtualMachinesDeployDiagnosticLogDeployLogAnalytics'
        policyDefinitionId: subscriptionResourceId('Microsoft.Authorization/policyDefinitions', 'Deploy-Diagnostics-VM')
        parameters: {
          logAnalytics: {
            value: logAnalytics
          }
          effect: {
            value: VirtualMachinesLogAnalyticsEffect
          }
          profileName: {
            value: profileName
          }
        }
      }
    ]
  }
}
