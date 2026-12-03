#!/usr/bin/env bash
# Salida solo texto (sin iconos Nerd Font) estilo dwm.
vol_line=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null || echo "")
desc=$(wpctl inspect @DEFAULT_AUDIO_SINK@ 2>/dev/null | awk -F' = ' '/node.description/ { print $2; exit }' | tr -d '"')

pct="?"
muted=false
if [[ "$vol_line" =~ Volume:\ ([0-9.]+) ]]; then
  pct=$(awk "BEGIN { printf \"%.0f\", ${BASH_REMATCH[1]} * 100 }")
fi
[[ "$vol_line" == *MUTED* ]] && muted=true

if $muted; then
  printf '{"text":"VOL --","class":"muted","tooltip":"%s\\nSilenciado · Clic: menú"}' "${desc:-Audio}"
elif [[ "$desc" == *Bluetooth* || "$desc" == *blue* ]]; then
  printf '{"text":"VOL %s%%","class":"bt","tooltip":"%s\\n%s%% · Clic: menú"}' "$pct" "${desc:-Audio}" "$pct"
else
  printf '{"text":"VOL %s%%","class":"normal","tooltip":"%s\\n%s%% · Clic: menú"}' "$pct" "${desc:-Audio}" "$pct"
fi
