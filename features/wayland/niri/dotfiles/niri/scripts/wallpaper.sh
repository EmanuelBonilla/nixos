#!/bin/sh
# Re-read WALLPAPER from ~/.env on every run.
# GIFs play through awww; other images use swaybg.
# Missing variable or missing image falls back to ~/.config/niri/bg.png.
envfile="$HOME/.env"
if [ -f "$envfile" ]; then
  WALLPAPER=$(grep -E '^(export[[:space:]]+)?WALLPAPER=' "$envfile" 2>/dev/null | tail -n1 | sed -E 's/^(export[[:space:]]+)?WALLPAPER=//; s/^"//; s/"$//' || true)
  LOCKWALLPAPER=$(grep -E '^(export[[:space:]]+)?LOCKWALLPAPER=' "$envfile" 2>/dev/null | tail -n1 | sed -E 's/^(export[[:space:]]+)?LOCKWALLPAPER=//; s/^"//; s/"$//' || true)
fi
wp="${WALLPAPER:-}"
case "$wp" in
"~/"*) wp="$HOME/${wp#~/}" ;;
esac
[ -f "$wp" ] || wp="$HOME/.config/niri/bg.png"
pkill -x swaybg 2>/dev/null || true

case "$wp" in
*.gif|*.GIF)
  if ! awww query >/dev/null 2>&1; then
    awww-daemon >/dev/null 2>&1 &
    i=0
    while [ "$i" -lt 50 ]; do
      awww query >/dev/null 2>&1 && break
      i=$((i + 1))
      sleep 0.05
    done
  fi
  awww img "$wp" --resize crop --transition-type none
  ;;
*)
  pkill -x awww-daemon 2>/dev/null || true
  exec swaybg -i "$wp" -m fill
  ;;
esac
