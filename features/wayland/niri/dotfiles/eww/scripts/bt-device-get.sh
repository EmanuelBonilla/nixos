#!/usr/bin/env bash
# Legacy shape: name|connected(yes/no)
set -euo pipefail
line=$("$(dirname "$0")/bt-list-get.sh" "${1:-0}")
[[ -z "$line" ]] && exit 0
IFS='|' read -r _kind _mac name conn <<<"$line"
echo "$name|$conn"
