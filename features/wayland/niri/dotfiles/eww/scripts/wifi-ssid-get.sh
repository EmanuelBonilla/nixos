#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
IF=$(wifi_if || true)
[[ -n "$IF" ]] || exit 0
nmcli -t -f ACTIVE,SSID dev wifi list ifname "$IF" 2>/dev/null \
  | awk -F: '$1 == "yes" { print $2; exit }'
