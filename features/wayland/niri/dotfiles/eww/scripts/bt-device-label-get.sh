#!/usr/bin/env bash
set -euo pipefail
line=$("$(dirname "$0")/bt-list-get.sh" "${1:-0}")
[[ -z "$line" ]] && exit 0
IFS='|' read -r kind _mac name conn <<<"$line"
if [[ "$kind" == "other" ]]; then
  echo "+ $name"
elif [[ "$conn" == "yes" ]]; then
  echo "● $name"
else
  echo "○ $name"
fi
