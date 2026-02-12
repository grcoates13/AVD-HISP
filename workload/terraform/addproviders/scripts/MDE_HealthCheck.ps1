<#
.SYNOPSIS
  Microsoft Defender for Endpoint Health & Telemetry Validator for AVD/Win11

.DESCRIPTION
  Validates onboarding, services, telemetry configuration, network access, and triggers activity.
#>

Write-Host "🛡  Microsoft Defender for Endpoint Health Check" -ForegroundColor Cyan

# Check Defender status
$mpStatus = Get-MpComputerStatus

Write-Host "`n[Defender Status]"
$mpStatus | Select-Object AMServiceEnabled, AMRunningMode, AntivirusEnabled, RealTimeProtectionEnabled

# Check Network Protection mode
$npMode = (Get-MpPreference).EnableNetworkProtection
Write-Host "`n[Network Protection Mode]"
switch ($npMode) {
    0 { Write-Host "🚫 Network Protection is OFF" }
    1 { Write-Host "🛡 Network Protection is in BLOCK mode" }
    2 { Write-Host "👀 Network Protection is in AUDIT mode" }
    default { Write-Host "❓ Unknown mode: $npMode" }
}

# Check onboarding registry
Write-Host "`n[Onboarding Status Registry Check]"
$onboardingKey = "HKLM:\SOFTWARE\Microsoft\Windows Advanced Threat Protection\Status"
if (Test-Path $onboardingKey) {
    Get-ItemProperty -Path $onboardingKey | Select-Object OnboardingState, OrgId
} else {
    Write-Host "❌ Onboarding status registry key not found"
}

# Check telemetry settings
Write-Host "`n[Telemetry Settings]"
$telemetryKey = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection"
if (Test-Path $telemetryKey) {
    Get-ItemProperty -Path $telemetryKey | Select-Object AllowTelemetry, DisableTelemetry, MaxTelemetryAllowed
} else {
    Write-Host "❌ Telemetry settings registry key not found"
}

# Check services
Write-Host "`n[Service Status]"
Get-Service sense, diagtrack | Format-Table -AutoSize

# Test key endpoints
Write-Host "`n[Network Connectivity Tests]"
$endpoints = @(
    "winatp-gw-uks.microsoft.com",
    "eu-v20.events.data.microsoft.com",
    "settings.data.microsoft.com",
    "dc.services.visualstudio.com"
)
foreach ($ep in $endpoints) {
    $result = Test-NetConnection -ComputerName $ep -Port 443
    if ($result.TcpTestSucceeded) {
        Write-Host ("{0,-40} : ✅ Reachable" -f $ep)
    } else {
        Write-Host ("{0,-40} : ❌ Blocked" -f $ep)
    }
}

# Trigger activity
Write-Host "`n[Triggering Activity]"
Start-MpScan -ScanType QuickScan
try {
    Invoke-WebRequest -Uri "https://smartscreentestratings2.net" -UseBasicParsing -TimeoutSec 10 -ErrorAction Stop
    Write-Host "🌐 Test URL reached (AUDIT mode or not blocked)"
} catch {
    Write-Host "⛔ Test URL blocked (likely BLOCK mode)"
}

Write-Host "`n✅ MDE validation script completed." -ForegroundColor Green
