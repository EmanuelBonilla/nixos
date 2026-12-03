#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
if bluetoothctl show 2>/dev/null | grep -q "Powered: yes"; then
  bluetoothctl power off
else
  bluetoothctl power on
fi
eww -c "$EWW_DIR" poll bt_power bt_d0 bt_d1 bt_d2 bt_d3 2>/dev/null || true
