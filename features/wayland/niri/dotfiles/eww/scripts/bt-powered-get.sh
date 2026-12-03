#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
bluetoothctl show 2>/dev/null | awk -F: '/Powered:/ { gsub(/ /,"",$2); print tolower($2); exit }'
