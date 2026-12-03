#!/usr/bin/env bash
# Wi‑Fi list row for index N (0–5): SSID|SIGNAL|ACTIVE
set -euo pipefail
source "$(dirname "$0")/env.sh"
idx=${1:-0}
IF=$(wifi_if || true)
[[ -n "$IF" ]] || { echo ""; exit 0; }
mapfile -t rows < <(
  nmcli -t -f ACTIVE,SSID,SIGNAL dev wifi list ifname "$IF" 2>/dev/null \
    | awk -F: '$2 != "" { print $1 "|" $2 "|" $3 }'
)
if ((${#rows[@]} <= idx)); then
  echo ""
  exit 0
fi
echo "${rows[$idx]}"
