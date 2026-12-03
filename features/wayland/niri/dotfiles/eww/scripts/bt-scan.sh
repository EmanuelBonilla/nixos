#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
bluetoothctl power on 2>/dev/null || true
bluetoothctl agent on 2>/dev/null || true
bluetoothctl default-agent 2>/dev/null || true
bluetoothctl scan on 2>/dev/null || true
sleep 8
bluetoothctl scan off 2>/dev/null || true
eww -c "$EWW_DIR" poll bt_d0 bt_d1 bt_d2 bt_d3 bt_d4 bt_d5 bt_d6 bt_d7 2>/dev/null || true
