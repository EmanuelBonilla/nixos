#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
IF=$(wifi_if || true)
[[ -n "$IF" ]] || exit 0
nmcli device wifi rescan ifname "$IF" 2>/dev/null || true
sleep 0.3
eww -c "$EWW_DIR" poll wifi_n0 wifi_n1 wifi_n2 wifi_n3 wifi_n4 wifi_n5 2>/dev/null || true
