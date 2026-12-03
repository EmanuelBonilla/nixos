#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
if nmcli -t -f WIFI general | grep -q enabled; then
  nmcli radio wifi off
else
  nmcli radio wifi on
fi
eww -c "$EWW_DIR" poll wifi_enabled wifi_ssid 2>/dev/null || true
