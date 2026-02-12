targetScope = 'subscription'

// ========== //
// Parameters //
// ========== //
@sys.description('Location where to deploy AVD management plane.')
param location string = 'uksouth'

@sys.description('AVD workload subscription ID, multiple subscriptions scenario.')
param subscriptionId string = '6029a58d-3d05-4787-ba1f-9ead7fe08aef'

@sys.description('Existing Azure log analytics workspace.')
param logAnalytics string = '/subscriptions/6029a58d-3d05-4787-ba1f-9ead7fe08aef/resourceGroups/rg-avd-hisp-prd-uks-monitoring/providers/Microsoft.OperationalInsights/workspaces/logavdprduks'

@sys.description('AVD Resource Group Name for the compute resources.')
param computeObjectsRgName string = 'rg-avd-hisp-prd-uks-hostpool'

@sys.description('AVD Resource Group Name for the service objects.')
param serviceObjectsRgName string = 'rg-avd-hisp-prd-uks-service-objects'

@sys.description('AVD Resource Group Name for the network resources.')
param networkObjectsRgName string = 'rg-avd-hisp-prd-uks-network'

@sys.description('AVD Resource Group Name for the storage resources.')
param storageObjectsRgName string = 'rg-avd-hisp-prd-uks-storage'

@sys.description('Do not modify, used to set unique value for resource deployment.')
param time string = utcNow()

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

// =========== //
// Variable declaration //
// =========== //
// Target RGs for policy assignment
var varPolicyAssignmentRgs = [
  {
    rgName: computeObjectsRgName
  }
  {
    rgName: serviceObjectsRgName
  }
  {
    rgName: networkObjectsRgName
  }
  {
    rgName: storageObjectsRgName
  }
]

// This variable contains a number of objects that load in the custom Azure Policy Definitions that are provided as part of the ESLZ/ALZ reference implementation. 
var varCustomPolicyDefinitions = [
  {
    deploymentName: 'App-Group-Diag'
    libDefinition: json(loadTextContent('../../../policies/monitoring/policyDefinitions/policy-definition-es-deploy-diagnostics-avd-application-group.json'))
  }
  {
    deploymentName: 'Host-Pool-Diag'
    libDefinition: json(loadTextContent('../../../policies/monitoring/policyDefinitions/policy-definition-es-deploy-diagnostics-avd-host-pool.json'))
  }
  {
    deploymentName: 'Scaling-Plan-Diag'
    libDefinition: json(loadTextContent('../../../policies/monitoring/policyDefinitions/policy-definition-es-deploy-diagnostics-avd-scaling-plan.json'))
  }
  {
    deploymentName: 'Workspace-Diag'
    libDefinition: json(loadTextContent('../../../policies/monitoring/policyDefinitions/policy-definition-es-deploy-diagnostics-avd-workspace.json'))
  }
  {
    deploymentName: 'NSG-Diag'
    libDefinition: json(loadTextContent('../../../policies/monitoring/policyDefinitions/policy-definition-es-deploy-diagnostics-network-security-group.json'))
  }
  {
    deploymentName: 'NIC-Diag'
    libDefinition: json(loadTextContent('../../../policies/monitoring/policyDefinitions/policy-definition-es-deploy-diagnostics-nic.json'))
  }
  {
    deploymentName: 'VM-Diag'
    libDefinition: json(loadTextContent('../../../policies/monitoring/policyDefinitions/policy-definition-es-deploy-diagnostics-virtual-machine.json'))
  }
  {
    deploymentName: 'vNet-Diag'
    libDefinition: json(loadTextContent('../../../policies/monitoring/policyDefinitions/policy-definition-es-deploy-diagnostics-virtual-network.json'))
  }
  {
    deploymentName: 'Azure-Files-Diag'
    libDefinition: json(loadTextContent('../../../policies/monitoring/policyDefinitions/policy-definition-es-deploy-diagnostics-azure-files.json'))
  }
]

// This variable contains a number of objects that load in the custom Azure Policy Set/Initiative Definitions that are provided as part of the ESLZ/ALZ reference implementation.
var varCustomPolicySetDefinitions = {
  deploymentName: 'policy-set-avd-diagnostics'
  libSetDefinition: json(loadTextContent('../../../policies/monitoring/policySets/policy-set-definition-es-deploy-diagnostics-to-log-analytics.json'))
  libSetChildDefinitions: [
    {
      definitionReferenceId: 'AVDAppGroupDeployDiagnosticLogDeployLogAnalytics'
      definitionId: subscriptionResourceId(
        'Microsoft.Authorization/policyDefinitions',
        'Deploy-Diagnostics-AVDAppGroup'
      )
      definitionParameters: {
        logAnalytics: logAnalytics
        effect: AVDAppGroupsLogAnalyticsEffect
        profileName: profileName
      }
    }
    {
      definitionReferenceId: 'AVDHostPoolsDeployDiagnosticLogDeployLogAnalytics'
      definitionId: subscriptionResourceId(
        'Microsoft.Authorization/policyDefinitions',
        'Deploy-Diagnostics-AVDHostPools'
      )
      definitionParameters: {
        logAnalytics: logAnalytics
        effect: AVDHostPoolsLogAnalyticsEffect
        profileName: profileName
      }
    }
    {
      definitionReferenceId: 'AVDScalingPlansDeployDiagnosticLogDeployLogAnalytics'
      definitionId: subscriptionResourceId(
        'Microsoft.Authorization/policyDefinitions',
        'Deploy-Diagnostics-AVDScalingPlans'
      )
      definitionParameters: {
        logAnalytics: logAnalytics
        effect: AVDScalingPlansLogAnalyticsEffect
        profileName: profileName
      }
    }
    {
      definitionReferenceId: 'AVDWorkspaceDeployDiagnosticLogDeployLogAnalytics'
      definitionId: subscriptionResourceId(
        'Microsoft.Authorization/policyDefinitions',
        'Deploy-Diagnostics-AVDWorkspace'
      )
      definitionParameters: {
        logAnalytics: logAnalytics
        effect: AVDWorkspaceLogAnalyticsEffect
        profileName: profileName
      }
    }
    {
      definitionReferenceId: 'NetworkSecurityGroupsDeployDiagnosticLogDeployLogAnalytics'
      definitionId: subscriptionResourceId(
        'Microsoft.Authorization/policyDefinitions',
        'Deploy-Diagnostics-NetworkSecurityGroups'
      )
      definitionParameters: {
        logAnalytics: logAnalytics
        effect: NetworkSecurityGroupsLogAnalyticsEffect
        profileName: profileName
      }
    }
    {
      definitionReferenceId: 'NetworkNICDeployDiagnosticLogDeployLogAnalytics'
      definitionId: subscriptionResourceId('Microsoft.Authorization/policyDefinitions', 'Deploy-Diagnostics-NIC')
      definitionParameters: {
        logAnalytics: logAnalytics
        effect: NetworkNICLogAnalyticsEffect
        profileName: profileName
      }
    }
    {
      definitionReferenceId: 'VirtualMachinesDeployDiagnosticLogDeployLogAnalytics'
      definitionId: subscriptionResourceId('Microsoft.Authorization/policyDefinitions', 'Deploy-Diagnostics-VM')
      definitionParameters: {
        logAnalytics: logAnalytics
        effect: VirtualMachinesLogAnalyticsEffect
        profileName: profileName
      }
    }
    {
      definitionReferenceId: 'VirtualNetworkDeployDiagnosticLogDeployLogAnalytics'
      definitionId: subscriptionResourceId(
        'Microsoft.Authorization/policyDefinitions',
        'Deploy-Diagnostics-VirtualNetwork'
      )
      definitionParameters: {
        logAnalytics: logAnalytics
        effect: VirtualNetworkLogAnalyticsEffect
        profileName: profileName
      }
    }
    {
      definitionReferenceId: 'AzureFilesDeployDiagnosticLogDeployLogAnalytics'
      definitionId: subscriptionResourceId('Microsoft.Authorization/policyDefinitions', 'Deploy-Diagnostics-AzureFiles')
      definitionParameters: {
        logAnalytics: logAnalytics
        effect: AzureFilesLogAnalyticsEffect
        profileName: profileName
      }
    }
  ]
}

// =========== //
// Deployments //
// =========== //

// Policy definitions.
module policyDefinitions './policyDefinitionsSubscriptions.bicep' = [
  for customPolicyDefinition in varCustomPolicyDefinitions: {
    scope: subscription(subscriptionId)
    name: 'Policy-Defin-${customPolicyDefinition.deploymentName}-${time}'
    params: {
      name: customPolicyDefinition.libDefinition.name
      displayName: customPolicyDefinition.libDefinition.properties.displayName
      metadata: customPolicyDefinition.libDefinition.properties.metadata
      mode: customPolicyDefinition.libDefinition.properties.mode
      parameters: customPolicyDefinition.libDefinition.properties.parameters
      policyRule: customPolicyDefinition.libDefinition.properties.policyRule
    }
  }
]

// Policy set definition.
module policySetDefinitions './policySetDefinitionsSubscriptions.bicep' = {
  scope: subscription(subscriptionId)
  name: 'Policy-Set-Definition-${time}'
  params: {
    name: varCustomPolicySetDefinitions.libSetDefinition.name
    description: varCustomPolicySetDefinitions.libSetDefinition.properties.description
    displayName: varCustomPolicySetDefinitions.libSetDefinition.properties.displayName
    metadata: varCustomPolicySetDefinitions.libSetDefinition.properties.metadata
    parameters: {
      logAnalytics: logAnalytics
      profileName: profileName
      NetworkSecurityGroupsLogAnalyticsEffect: NetworkSecurityGroupsLogAnalyticsEffect
      AVDAppGroupsLogAnalyticsEffect: AVDAppGroupsLogAnalyticsEffect
      NetworkNICLogAnalyticsEffect: NetworkNICLogAnalyticsEffect
      VirtualNetworkLogAnalyticsEffect: VirtualNetworkLogAnalyticsEffect
      VirtualMachinesLogAnalyticsEffect: VirtualMachinesLogAnalyticsEffect
      AVDScalingPlansLogAnalyticsEffect: AVDScalingPlansLogAnalyticsEffect
      AVDWorkspaceLogAnalyticsEffect: AVDWorkspaceLogAnalyticsEffect
      AVDHostPoolsLogAnalyticsEffect: AVDHostPoolsLogAnalyticsEffect
      AzureFilesLogAnalyticsEffect: AzureFilesLogAnalyticsEffect
    }
    policyDefinitions: [
      for policySetDef in varCustomPolicySetDefinitions.libSetChildDefinitions: {
        policyDefinitionReferenceId: policySetDef.definitionReferenceId
        policyDefinitionId: policySetDef.definitionId
        parameters: policySetDef.definitionParameters
      }
    ]
    policyDefinitionGroups: []
  }
  dependsOn: [
    policyDefinitions
  ]
}

// Policy set assignment.
module policySetAssignment '../../../../avm/1.0.0/ptn/authorization/policy-assignment/modules/resource-group.bicep' = [
  for policyAssignmentRg in varPolicyAssignmentRgs: {
    scope: resourceGroup(subscriptionId, policyAssignmentRg.rgName)
    name: 'Policy-Set-Assignment-${time}'
    params: {
      location: location
      name: varCustomPolicySetDefinitions.libSetDefinition.name
      description: varCustomPolicySetDefinitions.libSetDefinition.properties.description
      displayName: varCustomPolicySetDefinitions.libSetDefinition.properties.displayName
      metadata: varCustomPolicySetDefinitions.libSetDefinition.properties.metadata
      identity: 'SystemAssigned'
      roleDefinitionIds: [
        '/providers/Microsoft.Authorization/roleDefinitions/749f88d5-cbae-40b8-bcfc-e573ddc772fa'
        '/providers/Microsoft.Authorization/roleDefinitions/92aaf0da-9dab-42b6-94a3-d43ce8d16293'
      ]
      parameters: {
        logAnalytics: logAnalytics
        AVDAppGroupsLogAnalyticsEffect: AVDAppGroupsLogAnalyticsEffect
      }
      policyDefinitionId: subscriptionResourceId(
        'Microsoft.Authorization/policySetDefinitions',
        'policy-set-deploy-avd-diagnostics-to-log-analytics'
      )
    }
    dependsOn: [
      policySetDefinitions
    ]
  }
]

// Policy set remediation.
module policySetRemediation '../../../../avm/1.0.0/ptn/policy-insights/remediation/modules/resource-group.bicep' = [
  for (policyAssignmentRg, i) in varPolicyAssignmentRgs: {
    scope: resourceGroup(subscriptionId, policyAssignmentRg.rgName)
    name: 'Remm-Diag-${varCustomPolicySetDefinitions.deploymentName}-${i}'
    params: {
      name: '${varCustomPolicySetDefinitions.deploymentName}-${i}'
      policyAssignmentId: policySetAssignment[i].outputs.resourceId
    }
  }
]

// =========== //
// Outputs     //
// =========== //
