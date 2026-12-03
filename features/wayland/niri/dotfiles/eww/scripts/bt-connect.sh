#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
mac=${1:?}
if bluetoothctl info "$mac" 2>/dev/null | grep -q "Connected: yes"; then
  bluetoothctl disconnect "$mac"
else
  bluetoothctl connect "$mac"
fi
eww -c "$EWW_DIR" poll bt_d0 bt_d1 bt_d2 2>/dev/null || true
