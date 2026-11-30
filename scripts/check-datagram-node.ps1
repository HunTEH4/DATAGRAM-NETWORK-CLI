# Datagram Network CLI - Node Environment & System Readiness Check
Write-Host "=== Datagram Network Node Readiness Audit ===" -ForegroundColor Cyan
$OS = (Get-CimInstance Win32_OperatingSystem).Caption
$CPU = (Get-CimInstance Win32_Processor).Name
$RAM_GB = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)
$DiskFree_GB = [math]::Round((Get-PSDrive C).Free / 1GB, 2)
$Timestamp = (Get-Date).ToUniversalTime().ToString("yyyy-MM-dd HH:mm:ss")
$CliStatus = if (Get-Command datagram-cli -ErrorAction SilentlyContinue) { "Installed" } else { "Ready for Alpha Binary Install" }

$Report = @"
# Datagram Node Diagnostic Snapshot
- **Timestamp (UTC):** $Timestamp
- **OS:** $OS
- **CPU:** $CPU
- **Total RAM:** $RAM_GB GB
- **Free Disk Space:** $DiskFree_GB GB
- **CLI Binary Status:** $CliStatus
"@

New-Item -ItemType Directory -Force -Path ".\docs" | Out-Null
$Report | Out-File -Encoding utf8 ".\docs\node-health-report.md"
Write-Host "Diagnostic complete! Saved to .\docs\node-health-report.md" -ForegroundColor Green
