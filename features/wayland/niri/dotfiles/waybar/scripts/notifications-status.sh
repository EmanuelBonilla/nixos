#!/usr/bin/env bash
set -euo pipefail
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"
count=$(swaync-client -c -sw 2>/dev/null || echo 0)
[[ "$count" =~ ^[0-9]+$ ]] || count=0
dnd=$(swaync-client -D -sw 2>/dev/null || echo false)
class="none"
[[ "$dnd" == "true" ]] && class="dnd-none"
if (( count > 0 )); then
  [[ "$dnd" == "true" ]] && class="dnd-notification" || class="notification"
fi
tooltip="Notifications: ${count}"
[[ "$dnd" == "true" ]] && tooltip+=" (DND)"
printf '{"text":"NOTI (%s)","alt":"%s","tooltip":"%s","class":"%s"}\n' "$count" "$class" "$tooltip" "$class"
