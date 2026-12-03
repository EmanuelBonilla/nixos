#!/usr/bin/env bash
set -euo pipefail
line=$("$(dirname "$0")/wifi-n-get.sh" "${1:-0}")
[[ -z "$line" ]] && exit 0
IFS='|' read -r active ssid signal <<<"$line"
if [[ "$active" == "yes" ]]; then
  m="●"
else
  m="○"
fi
printf '%s %s  %s%%' "$m" "$ssid" "$signal"
