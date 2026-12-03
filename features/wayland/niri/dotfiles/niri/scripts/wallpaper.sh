#!/bin/sh
# Re-read WALLPAPER from ~/.config/niri/.env on every run.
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
exec swaybg -i "$wp" -m fill
