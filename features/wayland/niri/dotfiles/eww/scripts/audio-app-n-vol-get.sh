#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
line=$("$(dirname "$0")/audio-app-n-get.sh" "${1:-0}")
if [[ -z "$line" ]]; then echo 0; exit 0; fi
id=${line%%|*}
vol=$(wpctl get-volume "$id" 2>/dev/null | awk '/Volume:/ { printf "%.0f", $2 * 100; exit }')
echo "${vol:-0}"
