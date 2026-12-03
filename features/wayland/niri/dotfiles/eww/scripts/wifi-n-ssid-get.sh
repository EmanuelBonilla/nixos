#!/usr/bin/env bash
set -euo pipefail
line=$("$(dirname "$0")/wifi-n-get.sh" "${1:-0}")
[[ -z "$line" ]] && echo "" && exit 0
IFS='|' read -r _ ssid _ <<<"$line"
echo "$ssid"
