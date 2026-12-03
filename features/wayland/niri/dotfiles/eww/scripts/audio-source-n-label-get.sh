#!/usr/bin/env bash
set -euo pipefail
line=$("$(dirname "$0")/audio-source-n-get.sh" "${1:-0}")
[[ -z "$line" ]] && exit 0
IFS='|' read -r id _name def <<<"$line"
"$(dirname "$0")/audio-node-label.sh" "$id" "$def"
