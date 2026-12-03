#!/usr/bin/env bash
set -euo pipefail
line=$("$(dirname "$0")/bt-list-get.sh" "${1:-0}")
[[ -z "$line" ]] && exit 0
echo "$line" | cut -d'|' -f2
