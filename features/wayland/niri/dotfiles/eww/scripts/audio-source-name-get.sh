#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "$0")/env.sh"
wpctl status 2>/dev/null | awk '/^ ├─ Sources:/,/^ ├─ Filters:/ {
  if (match($0, /^ │  \*?[[:space:]]+[0-9]+\. (.+) +\[vol:/, m)) { print m[1]; exit }
}'
