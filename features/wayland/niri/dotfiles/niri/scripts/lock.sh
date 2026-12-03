#!/bin/sh
# Re-read LOCKWALLPAPER from ~/.config/niri/.env on every lock.
# Missing variable or missing image falls back to nixos.png.
envfile="$HOME/.env"
if [ -f "$envfile" ]; then
  WALLPAPER=$(grep -E '^(export[[:space:]]+)?WALLPAPER=' "$envfile" 2>/dev/null | tail -n1 | sed -E 's/^(export[[:space:]]+)?WALLPAPER=//; s/^"//; s/"$//' || true)
  LOCKWALLPAPER=$(grep -E '^(export[[:space:]]+)?LOCKWALLPAPER=' "$envfile" 2>/dev/null | tail -n1 | sed -E 's/^(export[[:space:]]+)?LOCKWALLPAPER=//; s/^"//; s/"$//' || true)
fi
wp="${LOCKWALLPAPER:-}"
case "$wp" in
"~/"*) wp="$HOME/${wp#~/}" ;;
esac
[ -f "$wp" ] || wp="$HOME/.config/niri/nixos.png"
exec swaylock -i "$wp" -s fill -c 11111b
