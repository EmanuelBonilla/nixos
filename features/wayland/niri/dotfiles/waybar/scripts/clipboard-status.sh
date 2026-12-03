#!/usr/bin/env bash
set -euo pipefail
export PATH="/run/current-system/sw/bin:${HOME}/.nix-profile/bin:${PATH:-/usr/bin:/bin}"

# Salida solo texto (sin iconos Nerd Font) estilo dwm.
count=0
if command -v cliphist &>/dev/null; then
  count=$(cliphist list 2>/dev/null | wc -l | tr -d ' ' || echo 0)
fi
tooltip="Clipboard"
if (( count > 0 )); then
  tooltip="Clipboard · ${count} items"
fi
printf '{"text":"CLIP","tooltip":"%s"}' "$tooltip"
