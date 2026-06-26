<#
Script:        CMIT-DRMM-Enable-LegacyNetworkProtocols.ps1
Author:        pellis@cmitsolutions.com
Version:       2026.06.26.001
Description:   This selectively reverses changes made by other scripts
Last Modified: 2026.06.26
Change Log:
  2026.06.26.001 - First version

#>

# =========================
# CONFIGURATION VARIABLES
# =========================

$EnableMDNS        = [int]( $env:EnableMDNS.ToLower() -eq 'true' )
$EnableMulticast   = [int]( $env:EnableMulticast.ToLower() -eq 'true' )
$EnableNetbios     = [int]( $env:EnableNetbios.ToLower() -eq 'true' )


# =========================
# FUNCTION: Set Registry Value
# =========================

function Set-RegValue {
    param (
        [string]$Path,
        [string]$Name,
        [int]$Value
    )

    if (-not (Test-Path $Path)) {
        New-Item -Path $Path -Force | Out-Null
    }

    New-ItemProperty -Path $Path -Name $Name -Value $Value -PropertyType DWord -Force | Out-Null

    Write-Output "Set $Name to $Value at $Path"
}

# =========================
# APPLY SETTINGS
# =========================

# EnableMDNS
if ($EnableMDNS) {
    Set-RegValue `
        -Path "HKLM:\SYSTEM\CurrentControlSet\Services\Dnscache\Parameters" `
        -Name "EnableMDNS" `
        -Value 1
}

# EnableMulticast
if ($EnableMulticast) {
    Set-RegValue `
        -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient" `
        -Name "EnableMulticast" `
        -Value 1
}

# EnableNetbios
if ($EnableNetbios) {
    Set-RegValue `
        -Path "HKLM:\SYSTEM\CurrentControlSet\Services\Dnscache\Parameters" `
        -Name "EnableNetbios" `
        -Value 1
}

Write-Output "Remediation complete."
``