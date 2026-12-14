#!/usr/bin/env bash
# Segundo en el que va la pista, a la izquierda; título a la derecha.
# Hueco corto: el título de la ventana activa sigue en el centro.
width=24

json_escape() {
  local s=$1
  s=${s//\\/\\\\}
  s=${s//\"/\\\"}
  s=${s//$'\n'/ }
  s=${s//$'\r'/ }
  printf '%s' "$s"
}

emit() {
  printf '{"text":"%s","class":"%s","tooltip":"%s"}\n' \
    "$(json_escape "$1")" \
    "$(json_escape "$2")" \
    "$(json_escape "$3")"
}

player=""
status=""
while IFS='|' read -r name st; do
  [[ -z "$name" ]] && continue
  if [[ "$st" == "Playing" ]]; then
    player=$name
    status=$st
    break
  fi
  if [[ -z "$player" && "$st" == "Paused" ]]; then
    player=$name
    status=$st
  fi
done < <(playerctl -a metadata --format '{{playerName}}|{{status}}' 2>/dev/null || true)

if [[ -z "$player" ]]; then
  elapsed=$(LC_TIME=C date +%H:%M)
  title="ambient"
  gap=2
  pad=$((width - ${#elapsed} - ${#title}))
  ((pad < gap)) && pad=$gap
  printf -v text '%s%*s%s' "$elapsed" "$pad" "" "$title"
  emit "$text" "ambient" "Nothing playing"
  exit 0
fi

elapsed=$(playerctl -p "$player" metadata --format '{{duration(position)}}' 2>/dev/null || true)
total=$(playerctl -p "$player" metadata --format '{{duration(mpris:length)}}' 2>/dev/null || true)
title=$(playerctl -p "$player" metadata --format '{{title}}' 2>/dev/null || true)
artist=$(playerctl -p "$player" metadata --format '{{artist}}' 2>/dev/null || true)
url=$(playerctl -p "$player" metadata --format '{{xesam:url}}' 2>/dev/null || true)

[[ -z "$elapsed" ]] && elapsed="0:00"
# VLC (y otros) a veces no mandan xesam:title si el archivo no tiene etiquetas.
if [[ -z "$title" && -n "$url" ]]; then
  title=$(python3 -c 'import os,sys; from urllib.parse import unquote, urlparse; p=unquote(urlparse(sys.argv[1]).path); print(os.path.splitext(os.path.basename(p))[0])' "$url" 2>/dev/null || true)
fi
[[ -z "$title" ]] && title="-----"
full_title=$title

# El tiempo transcurrido queda a la izquierda y el título al borde derecho.
gap=2
room=$((width - ${#elapsed} - gap))
((room < 1)) && room=1
if ((${#title} > room)); then
  if ((room > 3)); then
    title="${title:0:room-3}..."
  else
    title="${title:0:room}"
  fi
fi
pad=$((width - ${#elapsed} - ${#title}))
((pad < gap)) && pad=$gap
printf -v text '%s%*s%s' "$elapsed" "$pad" "" "$title"

class="playing"
[[ "$status" == "Paused" ]] && class="paused"

tooltip="$player"
[[ -n "$artist" ]] && tooltip+=" · $artist"
tooltip+=" · $full_title"
[[ -n "$total" && "$total" != "0:00" ]] && tooltip+=" · $elapsed / $total"

emit "$text" "$class" "$tooltip"
