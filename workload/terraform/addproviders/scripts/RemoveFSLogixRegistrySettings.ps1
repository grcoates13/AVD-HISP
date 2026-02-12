# Function to delete all registry properties under a given path
function Remove-RegistryProperties {
    param (
        [string]$RegistryPath
    )
    
    if (Test-Path $RegistryPath) {
        # Get all properties under the registry path
        $properties = Get-ItemProperty -Path $RegistryPath -ErrorAction SilentlyContinue

        foreach ($property in $properties.PSObject.Properties) {
            # Ignore system properties
            if ($property.Name -ne "PSPath" -and $property.Name -ne "PSParentPath" -and $property.Name -ne "PSChildName" -and $property.Name -ne "PSProvider") {
                Write-Host "Removing property: $($property.Name) from $RegistryPath"
                Remove-ItemProperty -Path $RegistryPath -Name $property.Name -Force -ErrorAction SilentlyContinue
            }
        }
    } else {
        Write-Host "Registry path not found: $RegistryPath"
    }
}

# Remove all FSLogix Profile settings
Remove-RegistryProperties -RegistryPath "HKLM:\SOFTWARE\FSLogix\Profiles"

# Remove all FSLogix ODFC settings
Remove-RegistryProperties -RegistryPath "HKLM:\SOFTWARE\Policies\FSLogix\ODFC"

# Remove all FSLogix Apps settings
Remove-RegistryProperties -RegistryPath "HKLM:\SOFTWARE\FSLogix\Apps"

Write-Host "All FSLogix registry settings have been removed successfully."