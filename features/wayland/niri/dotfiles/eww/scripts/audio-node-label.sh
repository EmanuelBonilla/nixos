#!/usr/bin/env bash
# Print human label for wpctl node id (default marker optional: yes/no)
set -euo pipefail
source "$(dirname "$0")/env.sh"
id=${1:?}
def=${2:-no}
desc=$(wpctl inspect "$id" 2>/dev/null | awk -F'"' '/node.description/ { print $2; exit }')
[[ -z "$desc" ]] && desc=$(wpctl inspect "$id" 2>/dev/null | awk -F'"' '/node.nick/ { print $2; exit }')
[[ -z "$desc" ]] && desc="Device $id"
if [[ "$def" == "yes" ]]; then
  echo "● $desc"
else
  echo "○ $desc"
fi
