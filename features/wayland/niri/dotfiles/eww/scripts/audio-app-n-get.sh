#!/usr/bin/env bash
# Stream row: id|display_name
set -euo pipefail
source "$(dirname "$0")/env.sh"
idx=${1:-0}
wpctl status 2>/dev/null | awk -v want="$idx" '
  /^Audio/ { audio=1; next }
  audio && /^Video/ { exit }
  audio && /^        [0-9]+\. / {
    if (match($0, /^        ([0-9]+)\. (.+)$/, m)) {
      name = m[2]
      gsub(/[[:space:]]+$/, "", name)
      if (n++ == want) { print m[1] "|" name; exit }
    }
  }
'
