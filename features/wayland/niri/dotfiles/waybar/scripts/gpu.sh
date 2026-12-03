#!/usr/bin/env bash
# Auto-detect Intel iGPU (sysfs) + NVIDIA (nvidia-smi). Portable across cardN order.
set -euo pipefail

export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"

parts=()
tooltip_lines=()

# Intel: vendor 0x8086 — card index varies by machine
intel_card=
for card in /sys/class/drm/card[0-9]; do
  vendor=$(cat "$card/device/vendor" 2>/dev/null || true)
  if [[ "$vendor" == "0x8086" && -r "$card/gt_cur_freq_mhz" ]]; then
    intel_card=$card
    break
  fi
done

if [[ -n "$intel_card" ]]; then
  cur=$(cat "$intel_card/gt_cur_freq_mhz" 2>/dev/null || echo "?")
  max=$(cat "$intel_card/gt_max_freq_mhz" 2>/dev/null || echo "?")
  busy=""
  if [[ -r "$intel_card/device/gpu_busy_percent" ]]; then
    busy=$(cat "$intel_card/device/gpu_busy_percent" 2>/dev/null || true)
  fi
  if [[ -n "$busy" ]]; then
    parts+=("GPU ${busy}%")
    tooltip_lines+=("Intel iGPU: ${busy}% · ${cur}/${max} MHz")
  else
    parts+=("GPU ${cur}MHz")
    tooltip_lines+=("Intel iGPU: ${cur} MHz (máx ${max})")
  fi
fi

# NVIDIA via nvidia-smi (independent of DRM card index)
if command -v nvidia-smi >/dev/null 2>&1; then
  nv=$(nvidia-smi --query-gpu=utilization.gpu,memory.used,memory.total,name \
    --format=csv,noheader,nounits 2>/dev/null | head -1 || true)
  if [[ -n "$nv" ]]; then
    IFS=',' read -r util mem_used mem_total name <<<"$nv"
    util=${util// /}
    mem_used=${mem_used// /}
    mem_total=${mem_total// /}
    name=${name## }
    parts+=("GPU ${util}%")
    tooltip_lines+=("${name}: ${util}% · VRAM ${mem_used}/${mem_total} MiB")
  fi
fi

if ((${#parts[@]} == 0)); then
  printf '{"text":"GPU ?","tooltip":"GPU no detectada"}'
  exit 0
fi

text=$(IFS=' '; echo "${parts[*]}")
tooltip=$(printf '%s\\n' "${tooltip_lines[@]}")
tooltip=${tooltip%"\\n"}

printf '{"text":"%s","tooltip":"%s"}' "$text" "$tooltip"
