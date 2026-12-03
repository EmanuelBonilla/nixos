#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
idx=${1:-0}
command -v cliphist &>/dev/null || exit 0
line=$(cliphist list 2>/dev/null | sed -n "$((idx + 1))p") || exit 0
[[ -z "$line" ]] && exit 0
text=${line#*$'\t'}
text=$(printf '%s' "$text" | tr '\n\r\t' ' ' | sed 's/  */ /g;s/^ //;s/ $//')
if [[ -z "$text" ]]; then
  echo "[non-text item]"
else
  if ((${#text} > 52)); then
    echo "${text:0:52}…"
  else
    echo "$text"
  fi
fi
