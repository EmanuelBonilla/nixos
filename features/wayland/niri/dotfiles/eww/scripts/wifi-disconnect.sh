#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
IF=$(wifi_if || true)
[[ -n "$IF" ]] || exit 0
nmcli device disconnect "$IF" 2>/dev/null || true
eww -c "$EWW_DIR" poll wifi_ssid 2>/dev/null || true
