#!/usr/bin/env bash
set -euo pipefail
line=$("$(dirname "$0")/audio-app-n-get.sh" "${1:-0}")
[[ -z "$line" ]] && exit 0
IFS='|' read -r _id name <<<"$line"
echo "$name" | cut -c1-28
