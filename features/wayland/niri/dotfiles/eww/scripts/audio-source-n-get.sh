#!/usr/bin/env bash
# Tab line: id|node_name|default(yes/no)
set -euo pipefail
source "$(dirname "$0")/env.sh"
idx=${1:-0}
wpctl list audio sources 2>/dev/null | awk -F'\t' -v want="$idx" '
  NF >= 3 {
    def = ($4 ~ /\*/) ? "yes" : "no"
    if (n++ == want) { print $1 "|" $2 "|" def; exit }
  }
'
