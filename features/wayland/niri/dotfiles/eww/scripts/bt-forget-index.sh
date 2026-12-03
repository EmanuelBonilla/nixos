#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
idx=${1:-0}
line=$("$(dirname "$0")/bt-list-get.sh" "$idx")
[[ -z "$line" ]] && exit 0
kind=${line%%|*}
[[ "$kind" != "paired" ]] && exit 0
mac=$(echo "$line" | cut -d'|' -f2)
bluetoothctl disconnect "$mac" 2>/dev/null || true
bluetoothctl remove "$mac" 2>/dev/null || true
eww -c "$EWW_DIR" poll bt_d0 bt_d1 bt_d2 bt_d3 bt_d4 bt_d5 bt_d6 bt_d7 2>/dev/null || true
