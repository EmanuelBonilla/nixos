#!/usr/bin/env bash
set -euo pipefail
dir=$(dirname "$0")
source "$dir/env.sh"
idx=${1:-0}
line=$("$dir/bt-list-get.sh" "$idx")
[[ -z "$line" ]] && exit 0
IFS='|' read -r kind mac _name _conn <<<"$line"

if [[ "$kind" == "other" ]]; then
  bluetoothctl pair "$mac" 2>/dev/null || true
  bluetoothctl trust "$mac" 2>/dev/null || true
  bluetoothctl connect "$mac" 2>/dev/null || true
else
  if bluetoothctl info "$mac" 2>/dev/null | grep -q "Connected: yes"; then
    bluetoothctl disconnect "$mac"
  else
    bluetoothctl connect "$mac"
  fi
fi

eww -c "$EWW_DIR" poll bt_d0 bt_d1 bt_d2 bt_d3 bt_d4 bt_d5 bt_d6 bt_d7 2>/dev/null || true
