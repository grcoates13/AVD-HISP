# Define variables
$TaskName = "FSLogixCredentialSetup"
$LogPath = "C:\ProgramData\FSLogixCredentialSetup.log"
$ScriptPath = "C:\ProgramData\FSLogixCredentialSetup.ps1"

# File server name construction
$serverName = "stfxavdukshisp0fny"
$fileServer = "$serverName.file.core.windows.net"
$user = "localhost\$serverName"

# Key Vault details - update these values
$KeyVaultName = "kv-avd-hisp-0fny"      # the Key Vault name
$SecretName = "$serverName"  # the secret name stored in Key Vault

# Start transcript logging
Start-Transcript -Path $LogPath -Append
$ErrorActionPreference = "Stop"

# Function to retrieve an access token using the local managed identity endpoint
function Get-ManagedIdentityToken {
    param(
        [string]$LocalEndpoint = "http://169.254.169.254/metadata/identity/oauth2/token",
        [string]$ApiVersion    = "2019-08-01",
        [string]$Resource      = "https://vault.azure.net"
    )
    
    Write-Host "LocalEndpoint: $LocalEndpoint"
    $headers = @{ "Metadata" = "true" }
    
    # URL-encode the resource value to ensure a valid query string.
    $encodedResource = [uri]::EscapeDataString($Resource)
    
    $params = @{
        "api-version" = $ApiVersion
        "resource"    = $encodedResource
    }
    
    # Build the query string from the parameters
    $queryString = ($params.GetEnumerator() | ForEach-Object { "$($_.Key)=$($_.Value)" }) -join '&'
    
    # Explicitly concatenate the endpoint, question mark, and query string
    $uriString = $LocalEndpoint + "?" + $queryString
    
    # Convert to a URI object to verify proper formation
    $uri = [Uri]$uriString
    Write-Host "Constructed URI: $uri"
    
    try {
        $response = Invoke-RestMethod -Method GET -Uri $uri -Headers $headers
        return $response.access_token
    }
    catch {
        Write-Host "Failed to retrieve access token: $_"
        Stop-Transcript
        Exit 1
    }
}

# Retrieve the managed identity token
Write-Host "Requesting access token via managed identity..."
$accessToken = Get-ManagedIdentityToken

# Build the Key Vault URL for the secret
$keyVaultUri = "https://$KeyVaultName.vault.azure.net"
$secretUri = "$keyVaultUri/secrets/${SecretName}?api-version=7.2"

# Retrieve the secret from Key Vault using the REST API and managed identity token
try {
    Write-Host "Retrieving secret '$SecretName' from Key Vault '$KeyVaultName'..."
    $kvHeaders = @{
        "Authorization" = "Bearer $accessToken"
    }
    $secretResponse = Invoke-RestMethod -Method GET -Uri $secretUri -Headers $kvHeaders
    $secret = $secretResponse.value
    if (-not $secret) {
        throw "The secret retrieved from Key Vault is empty."
    }
    Write-Host "Secret retrieved successfully."
}
catch {
    Write-Host "Error retrieving secret from Key Vault: $_"
    Stop-Transcript
    Exit 1
}

# Remove any old FSLogix credentials
cmd.exe /c "cmdkey.exe /delete:$fileServer"
Write-Host "Removed old FSLogix credential for $fileServer..."

# Set LSA registry setting for authentication
New-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa" -Name "LsaCfgFlags" -Value 0 -PropertyType DWORD -Force
Write-Host "LSA registry setting configured."

# Store credential persistently in Windows Credential Manager using retrieved secret
cmd.exe /c "cmdkey.exe /add:$fileServer /user:$user /pass:$secret"
Write-Host "Credential stored in Windows Credential Manager."

# Confirm that the credential was stored
$creds = cmd.exe /c "cmdkey.exe /list"
if ($creds -match $fileServer) {
    Write-Host "Credential successfully stored for $fileServer"
}
else {
    Write-Host "Failed to store credential for $fileServer"
    Stop-Transcript
    Exit 1
}

# Update NTFS permissions on the script file (FSLogixCredentialSetup.ps1)
Write-Host "Setting ACLs on FSLogixCredentialSetup.ps1 file..."
icacls $ScriptPath /inheritance:r
icacls $ScriptPath /grant "SYSTEM:F"
icacls $ScriptPath /grant "Administrators:F"
icacls $ScriptPath /remove Users
icacls $ScriptPath /remove "Authenticated Users"
Write-Host "NTFS permissions updated on script file."

# Update NTFS permissions on the log file
Write-Host "Setting ACLs on FSLogixCredentialSetup.log file..."
icacls $LogPath /inheritance:r
icacls $LogPath /grant "SYSTEM:F"
icacls $LogPath /grant "Administrators:F"
icacls $LogPath /grant "SYSTEM:W"
icacls $LogPath /remove Users
icacls $LogPath /remove "Authenticated Users"
Write-Host "NTFS permissions updated on log file."

# Stop logging
Stop-Transcript
Exit 0
# End of script