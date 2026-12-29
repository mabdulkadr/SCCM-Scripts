<#
.TITLE
    Uninstall-SCCMRemoteTools - Remove the SCCM Remote Tools client

.SYNOPSIS
    Uninstalls the Configuration Manager Remote Tools client standalone installation.

.DESCRIPTION
    This script performs a complete removal of the SCCM Remote Tools client, including:
    - Deleting the installation directory.
    - Removing registry entries related to the Configuration Manager Remote Tools client.
    - Deleting the Start Menu shortcut for the Remote Control tool.

    The script automatically handles both 32-bit and 64-bit operating systems by targeting the appropriate registry paths.

    Supports -WhatIf / -Confirm (SupportsShouldProcess): run with -WhatIf to preview
    every removal without deleting anything. Each removal is wrapped in try/catch;
    the script exits 1 if any removal fails and 0 on success.

.TAGS
    SCCM, Remote Tools, Uninstall

.PLATFORM
    Windows

.PERMISSIONS
    Administrator rights to remove Program Files, HKLM registry keys, and the Start Menu shortcut

.AUTHOR
    Mohammad Abdelkader Omar

.EXAMPLE
    .\Uninstall-SCCMRemoteTools.ps1

    This command runs the script to completely uninstall the SCCM Remote Tools client from the system.

.EXAMPLE
    .\Uninstall-SCCMRemoteTools.ps1 -WhatIf

    Shows what would be removed without deleting anything.

.NOTES
    Website : momar.tech
    Date    : 2024-11-04
#>

#Requires -Version 5.1

[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
param()

$script:RemovalFailed = $false

function Remove-ItemGuarded {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][string]$Description
    )
    if (Test-Path $Path) {
        if ($PSCmdlet.ShouldProcess($Path, "Remove $Description")) {
            try {
                Remove-Item -Path $Path -Recurse -Force -ErrorAction Stop
                Write-Output "Removed $Description`: $Path"
            } catch {
                $script:RemovalFailed = $true
                Write-Error "Failed to remove $Description ($Path): $($_.Exception.Message)"
            }
        }
    }
}

# Define the installation directory for SCCM Remote Tools
$Installdir = "$env:ProgramFiles\CMremoteControl"

# Remove the installation directory and all its contents
Remove-ItemGuarded -Path $Installdir -Description 'installation directory'

# Remove related registry entries based on the operating system's architecture
If ([Environment]::Is64BitOperatingSystem) {
    # For 64-bit systems, remove registry entries under Wow6432Node
    Remove-ItemGuarded -Path "HKLM:\SOFTWARE\Wow6432Node\Microsoft\ConfigMgr10" -Description '64-bit registry entries for SCCM Remote Tools'
} Else {
    # For 32-bit systems, remove registry entries under the standard path
    Remove-ItemGuarded -Path "HKLM:\SOFTWARE\Microsoft\ConfigMgr10" -Description '32-bit registry entries for SCCM Remote Tools'
}

# Remove the Start Menu shortcut for Remote Control
$ShortcutPath = "$Env:ProgramData\Microsoft\Windows\Start Menu\Remote control.lnk"
Remove-ItemGuarded -Path $ShortcutPath -Description 'Start Menu shortcut'

if ($script:RemovalFailed) {
    Write-Output "SCCM Remote Tools uninstall completed with errors - see messages above."
    exit 1
}

# Script completed successfully
Write-Output "SCCM Remote Tools client has been successfully uninstalled."
exit 0
