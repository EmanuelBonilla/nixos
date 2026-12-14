#!/usr/bin/env bash
# Título de la ventana enfocada. Si no hay ninguna, el día de la semana en inglés.
set -euo pipefail
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"

json_escape() {
  local s=$1
  s=${s//\\/\\\\}
  s=${s//\"/\\\"}
  s=${s//$'\n'/ }
  s=${s//$'\r'/ }
  printf '%s' "$s"
}

title=""
if raw=$(niri msg -j focused-window 2>/dev/null); then
  title=$(jq -r 'select(type == "object") | .title // empty' <<<"$raw" 2>/dev/null || true)
fi

if [[ -z "$title" ]]; then
  day=$(LC_TIME=C date +%A)
  printf '{"text":"%s","class":"idle","tooltip":"No active window"}\n' \
    "$(json_escape "$day")"
  exit 0
fi

title=${title% — Zen Browser}
title=${title% - Cursor}
title=${title% - kitty}

printf '{"text":"%s","class":"focused","tooltip":"%s"}\n' \
  "$(json_escape "$title")" \
  "$(json_escape "$title")"
