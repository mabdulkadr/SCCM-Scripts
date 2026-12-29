# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Changed

- `CM Remote Control Tool/Uninstall-SCCMRemoteTools.ps1`: removals are now guarded by `SupportsShouldProcess` (`-WhatIf`/`-Confirm`), wrapped in try/catch, and the script exits 1 if any removal fails.
- `Fix-SCCMClientCert/Fix-SCCMClientCert.ps1`: the MachineKeys deletion step and the ccmexec restart are now guarded by `SupportsShouldProcess` (`-WhatIf`/`-Confirm`); the backup step is unchanged and still runs first.
- Documentation standardised to the unified layout: README restructured (Overview / Features / Requirements / Installation / Usage / Examples / Index / Safety / Logging & Exit Codes), badge row reduced to the standard set, broken issue link fixed, and this CHANGELOG plus CONTRIBUTING.md introduced. (2026-12-29)

> For the project history before this file was introduced, see the Git commit history.
