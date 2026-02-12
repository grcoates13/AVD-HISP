$asrIds = (Get-MpPreference).AttackSurfaceReductionRules_Ids
$asrActions = (Get-MpPreference).AttackSurfaceReductionRules_Actions

if ($asrIds.Count -ne $asrActions.Count) {
    Write-Host "Mismatch in ASR IDs and Actions. Unable to map correctly." -ForegroundColor Red
} else {
    $asrResult = @()

    for ($i = 0; $i -lt $asrIds.Count; $i++) {
        $asrResult += [PSCustomObject]@{
            Rule_GUID = $asrIds[$i]
            Action    = switch ($asrActions[$i]) {
                '0' { "Disabled" }
                '1' { "Block" }
                '2' { "Audit" }
                '6' { "Warn" }
                default { "Unknown ($($asrActions[$i]))" }
            }
        }
    }

    $asrResult | Format-Table -AutoSize
}
