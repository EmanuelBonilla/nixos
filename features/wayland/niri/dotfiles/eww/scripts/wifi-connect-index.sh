#!/usr/bin/env bash
set -euo pipefail
dir=$(dirname "$0")
ssid=$("$dir/wifi-n-ssid-get.sh" "${1:-0}")
[[ -z "$ssid" ]] && exit 0
exec "$dir/wifi-connect.sh" "$ssid"
