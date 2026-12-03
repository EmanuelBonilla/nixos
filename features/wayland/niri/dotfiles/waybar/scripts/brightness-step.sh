#!/usr/bin/env bash
# Brillo: escribe en /sys/class/backlight (no hace falta el binario brightnessctl).
# En NixOS sí hace falta permiso udev + grupo video, p. ej.:
#   services.udev.packages = [ pkgs.brightnessctl ];
#   users.users.anthe.extraGroups = [ "video" ];
# Luego rebuild y reiniciar sesión (o replug / udevadm trigger).
set -euo pipefail

export PATH="/run/current-system/sw/bin:${HOME}/.nix-profile/bin:${PATH:-/usr/bin:/bin}"

dir=${1:-up}
step_pct=${2:-10}
device=${BACKLIGHT_DEVICE:-intel_backlight}

sysfs="/sys/class/backlight/${device}/brightness"
max_file="/sys/class/backlight/${device}/max_brightness"

[[ -r "$max_file" && -e "$sysfs" ]] || exit 1

max=$(<"$max_file")
cur=$(<"$sysfs")
step=$(( max * step_pct / 100 ))
(( step < 1 )) && step=1

case "$dir" in
  up|+) new=$(( cur + step )) ;;
  down|-) new=$(( cur - step )) ;;
  *) exit 1 ;;
esac

(( new > max )) && new=$max
(( new < 1 )) && new=1

if [[ -w "$sysfs" ]]; then
  printf '%s\n' "$new" >"$sysfs"
  exit 0
fi

# Fallback si brightnessctl está instalado (mismo backend, a veces más cómodo).
if command -v brightnessctl &>/dev/null; then
  case "$dir" in
    up|+) brightnessctl --device="$device" set "+${step_pct}%" ;;
    down|-) brightnessctl --device="$device" set "${step_pct}%-" ;;
  esac
  exit 0
fi

exit 1
