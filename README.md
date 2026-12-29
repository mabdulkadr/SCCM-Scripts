<div align="center">

# SCCM Scripts

**PowerShell scripts for SCCM client repair and remote control**

سكربتات PowerShell صغيرة ومركزة لعمليات عميل Configuration Manager والتحكم عن بُعد.

[![PowerShell](https://img.shields.io/badge/PowerShell-5.1%2B-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](https://learn.microsoft.com/en-us/powershell/)
[![Platform](https://img.shields.io/badge/Platform-Windows-0F172A?style=for-the-badge)](https://www.microsoft.com/windows)
[![License](https://img.shields.io/badge/License-MIT-F59E0B?style=for-the-badge)](LICENSE)
[![CI](https://github.com/mabdulkadr/SCCM-Scripts/actions/workflows/ci.yml/badge.svg)](https://github.com/mabdulkadr/SCCM-Scripts/actions/workflows/ci.yml)

</div>

## Overview

**SCCM Scripts** is a compact collection of Configuration Manager (MECM) client utilities. Each module lives in its own folder with its script and, where available, its own README, so a helpdesk engineer can grab only the tool they need. The modules cover installing/removing the SCCM remote-control viewer, repairing a broken client certificate, repairing a client installation, and triggering the standard client evaluation cycles.

## Features

- **Focused modules** — one task per folder; no cross-module dependencies; console-driven PowerShell with minimal prerequisites.
- **Remote control tooling** — `CmRcViewer.exe` and its resource DLLs (Microsoft Configuration Manager remote-control binaries) are bundled with install/uninstall scripts for the SCCM remote-control viewer.
- **Client remediation** — certificate repair, full client repair, and standard action triggers (inventory, policy, compliance).

## Requirements

| Item | Requirement |
| --- | --- |
| Operating System | Windows 10 / 11 or Windows Server with the SCCM client installed |
| PowerShell | Windows PowerShell **5.1 or later** |
| Permissions | Local Administrator on the target machine; access to the SCCM management point for repair and action scripts |

## Installation

```powershell
git clone https://github.com/mabdulkadr/SCCM-Scripts.git
```

Each module is self-contained: copy the module folder you need and run its script.

## Usage

Run a module's script from its folder; see each script's comment-based help (`Get-Help .\ScriptName.ps1 -Detailed`) for details. Quick start:

```powershell
# Repair a broken SCCM client certificate (backs up MachineKeys first)
.\Fix-SCCMClientCert\Fix-SCCMClientCert.ps1
```

## Examples

- **Preview an uninstall:** `.\CM Remote Control Tool\Uninstall-SCCMRemoteTools.ps1 -WhatIf` shows every removal before anything is deleted.
- **Trigger client cycles:** run `Trigger-SCCMClientActions.ps1` to start the standard client evaluation cycles (inventory, policy, compliance) on a machine.

## Index

| Module | Purpose |
| --- | --- |
| `CM Remote Control Tool\Install-SCCMRemoteTools.ps1` | Installs the SCCM remote-control viewer components |
| `CM Remote Control Tool\Uninstall-SCCMRemoteTools.ps1` | Removes the remote-control viewer components (supports `-WhatIf`) |
| `Fix-SCCMClientCert\Fix-SCCMClientCert.ps1` | Repairs a broken client certificate (backs up MachineKeys first; deletion guarded by `-WhatIf`/`-Confirm`) |
| `Repair-SCCMClient\Repair-SCCMClient.ps1` | Repairs a broken Configuration Manager client |
| `Trigger-SCCMClientActions\Trigger-SCCMClientActions.ps1` | Triggers standard client evaluation cycles |

Project structure:

```text
SCCM-Scripts/
|
|-- CM Remote Control Tool/
|   |-- Install-SCCMRemoteTools.ps1
|   |-- Uninstall-SCCMRemoteTools.ps1
|   |-- CmRcViewer.exe
|   |-- RdpCoreSccm.dll
|   |-- 00000409\CmRcViewerRes.dll
|   `-- README.md
|-- Fix-SCCMClientCert/
|   |-- Fix-SCCMClientCert.ps1
|   `-- README.md
|-- Repair-SCCMClient/
|   `-- Repair-SCCMClient.ps1
|-- Trigger-SCCMClientActions/
|   `-- Trigger-SCCMClientActions.ps1
`-- README.md
```

## Safety

- The `CmRcViewer.exe` binary and resource DLLs are Microsoft Configuration Manager binaries shipped in the remote-control module; verify their provenance before distribution.
- Run repairs on a pilot device first; client reinstall can briefly interrupt policy processing.
- `Uninstall-SCCMRemoteTools.ps1` and `Fix-SCCMClientCert.ps1` support `-WhatIf`/`-Confirm`; `Fix-SCCMClientCert.ps1` always backs up the MachineKeys store before deleting anything.

## Logging & Exit Codes

- Scripts are action tools: console output only, no HTML reports.
- `Uninstall-SCCMRemoteTools.ps1` exits 0 on success and 1 if any removal fails; `Fix-SCCMClientCert.ps1` exits 1 when prerequisites (administrator rights, MachineKeys folder, backup) fail.

## Changelog

See [CHANGELOG.md](CHANGELOG.md). Latest: documentation standardised to the unified layout; `Uninstall-SCCMRemoteTools.ps1` and `Fix-SCCMClientCert.ps1` gained `SupportsShouldProcess` guards and try/catch error handling (2026-12-29).

## Contributing

Contributions are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md). Report issues at [github.com/mabdulkadr/SCCM-Scripts/issues](https://github.com/mabdulkadr/SCCM-Scripts/issues).

## License

This project is licensed under the [MIT License](LICENSE).

## Author

**Mohammad Abdelkader Omar** — [momar.tech](https://www.momar.tech/) · Tool page: [SCCM Scripts on momar.tech](https://www.momar.tech/p/sccm-scripts-tool.html) · GitHub: [@mabdulkadr](https://github.com/mabdulkadr)

---

## Disclaimer

This collection and every script it contains are provided as-is with no warranty of any kind. Test the tools in a staging environment before deploying to production. The authors assume no liability for any damage or data loss resulting from their use.

<div align="center">

**If this collection saves you time, star the repo — it helps others find it.**

[![Buy Me A Coffee](https://img.shields.io/badge/Buy%20Me%20A%20Coffee-FFDD00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black)](https://www.buymeacoffee.com/mabdulkadrx)

Built with [**PowerShell Enterprise Admin**](https://github.com/mabdulkadr/powershell-enterprise-admin)

</div>
