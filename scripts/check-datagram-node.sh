#!/usr/bin/env bash
set -euo pipefail
echo "======================================================================="
echo " Datagram Network — Linux Node Readiness & Pre-Flight Diagnostic CLI"
echo "======================================================================="
PASS=0
WARN=0
check_pass() { echo "[✓] $1"; PASS=$((PASS+1)); }
check_warn() { echo "[!] $1"; WARN=$((WARN+1)); }
OS_NAME=$(uname -s)
ARCH_NAME=$(uname -m)
if [[ "$OS_NAME" == "Linux" && "$ARCH_NAME" == "x86_64" ]]; then check_pass "OS & Architecture        : $OS_NAME $ARCH_NAME (Supported)"; else check_warn "OS & Architecture        : $OS_NAME $ARCH_NAME (Ubuntu 20.04+ x86_64 recommended)"; fi
CPU_CORES=$(nproc 2>/dev/null || echo 1)
if [[ "$CPU_CORES" -ge 4 ]]; then check_pass "CPU Allocation           : ${CPU_CORES} vCPU (Meets 4-Core Alpha Spec)"; else check_warn "CPU Allocation           : ${CPU_CORES} vCPU (Below 4-Core minimum spec)"; fi
TOTAL_RAM_MB=$(free -m | awk '/^Mem:/{print $2}')
if [[ "$TOTAL_RAM_MB" -ge 3800 ]]; then check_pass "Memory Allocation        : ${TOTAL_RAM_MB} MB RAM (Meets 4 GB Alpha Spec)"; else check_warn "Memory Allocation        : ${TOTAL_RAM_MB} MB RAM (Below 4 GB minimum spec)"; fi
FREE_DISK_GB=$(df -BG / | awk 'NR==2 {gsub("G",""); print $4}')
if [[ "$FREE_DISK_GB" -ge 20 ]]; then check_pass "Available Disk Space     : ${FREE_DISK_GB} GB Free"; else check_warn "Available Disk Space     : ${FREE_DISK_GB} GB Free (20 GB+ recommended)"; fi
MISSING_DEPS=()
for cmd in screen wget curl; do if ! command -v "$cmd" >/dev/null 2>&1; then MISSING_DEPS+=("$cmd"); fi; done
if [[ ${#MISSING_DEPS[@]} -eq 0 ]]; then check_pass "Runtime Dependencies     : screen, wget, curl installed"; else check_warn "Runtime Dependencies     : Missing (${MISSING_DEPS[*]}) -> run: sudo apt install -y ${MISSING_DEPS[*]}"; fi
if command -v datagram-cli >/dev/null 2>&1; then check_pass "Datagram CLI Binary      : Installed at $(command -v datagram-cli)"; else check_warn "Datagram CLI Binary      : Not found in /usr/local/bin/datagram-cli yet"; fi
if curl -s --max-time 5 https://dashboard.datagram.network >/dev/null 2>&1; then check_pass "Endpoint Reachability    : dashboard.datagram.network reachable"; else check_warn "Endpoint Reachability    : Unable to reach dashboard.datagram.network (check firewall/DNS)"; fi
echo "-----------------------------------------------------------------------"
if [[ "$WARN" -eq 0 ]]; then echo "STATUS: NODE READY FOR DEPLOYMENT ($PASS passed, 0 warnings)"; else echo "STATUS: ACTION NEEDED ($PASS passed, $WARN warning(s) — review [!] items above)"; fi