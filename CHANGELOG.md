# Changelog

All notable additions and improvements made in `Obi1Web3/DATAGRAM-NETWORK-CLI` are documented below.

## [v0.2.0-alpha] - 2026-12-01

### Added
- **Cross-Platform Linux/Ubuntu Diagnostic Script (`scripts/check-datagram-node.sh`):** POSIX/Bash pre-flight validator checking Ubuntu/Linux architecture, vCPU cores, RAM, free disk space, required packages (`screen`, `wget`, `curl`), `datagram-cli` binary presence, and Datagram endpoint reachability.
- **Executable Git Permissions:** Tracked `check-datagram-node.sh` with `+x` executable mode for immediate VPS execution.

## [v0.1.0-alpha] - 2026-12-01

### Added
- **Automated Node Readiness Diagnostic Script (`scripts/check-datagram-node.ps1`):** PowerShell pre-flight CLI checks for system resources, network/port availability, and runtime dependencies prior to spinning up a Datagram node.
- **Expanded Setup & Telemetry Documentation (`docs/`):** Step-by-step onboarding documentation covering Alpha Testnet node configuration, troubleshooting, and telemetry verification.
- **Repository Metadata & Ecosystem Indexing:** Structured repository topics (`cli-tool`, `datagram-network`, `depin`, `node-runner`, `web3-infrastructure`) and linked Web3 ecosystem documentation.

