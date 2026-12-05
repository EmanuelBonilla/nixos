#!/usr/bin/env bash
# Waybar: layout activo (niri) y M de mayúsculas.
# La M sale en gris y pasa a blanco con Caps Lock.
# Lee el LED por evdev; hace falta el grupo input.
set -euo pipefail
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"

# LED_CAPSL = bit 1. Junta el portátil y los teclados externos.
caps_locked() {
  perl -e '
    use Fcntl;
    my $on = 0;
    for my $evdev (glob "/sys/class/input/event*") {
      next unless -d $evdev;
      my ($base) = $evdev =~ m{([^/]+)$};
      open my $ledf, "<", "$evdev/device/capabilities/led" or next;
      my $led = <$ledf> // "";
      close $ledf;
      my ($hex) = $led =~ /([0-9a-fA-F]+)/;
      next unless defined $hex && (hex($hex) & 2);
      sysopen(my $fh, "/dev/input/$base", O_RDONLY | O_NONBLOCK) or next;
      my $buf = pack("Q", 0);
      # EVIOCGLED(sizeof(unsigned long))
      if (ioctl($fh, 0x80084519, $buf)) {
        my ($bits) = unpack("Q", $buf);
        $on = 1 if $bits & 2;
      }
      close $fh;
      last if $on;
    }
    exit($on ? 0 : 1);
  '
}

emit() {
  local json name idx code cls mcolor caps
  if ! json=$(niri msg -j keyboard-layouts 2>/dev/null); then
    code="?"
    cls="unknown"
    name="no disponible"
  else
    idx=$(jq -r '.current_idx // 0' <<<"$json")
    name=$(jq -r --argjson i "$idx" '.names[$i] // "Unknown"' <<<"$json")
    case "$name" in
      *English*) code="EN"; cls="en" ;;
      *Spanish*) code="ES"; cls="es" ;;
      *)         code="${name:0:2}"; code="${code^^}"; cls="other" ;;
    esac
  fi

  if caps_locked; then
    mcolor="#ffffff"
    caps="activadas"
  else
    mcolor="#555555"
    caps="desactivadas"
  fi

  jq -nc \
    --arg t "${code} <span foreground=\"${mcolor}\">M</span>" \
    --arg c "$cls" \
    --arg tt "Teclado: ${name}
Mayúsculas: ${caps}
Clic: cambiar idioma" \
    '{text: $t, class: $c, tooltip: $tt}'
}

last=""
while true; do
  line=$(emit || true)
  if [[ -n "$line" && "$line" != "$last" ]]; then
    printf '%s\n' "$line"
    last=$line
  fi
  sleep 0.25
done
