#!/usr/bin/env bash
# Print three lines: workspace idx or empty for slots 1–3 (always left-aligned).
set -euo pipefail
export PATH="/run/current-system/sw/bin:${PATH:-/usr/bin:/bin}"

out=$(niri msg -j focused-output 2>/dev/null | jq -r '.name // empty')
[[ -z "$out" ]] && { printf '\n\n\n'; exit 0; }

mapfile -t idxs < <(
  niri msg -j workspaces 2>/dev/null \
    | jq -r --arg o "$out" '
        [.[] | select(.output == $o) | .idx] | sort_by(.)[]'
)

n=${#idxs[@]}
if (( n == 0 )); then
  printf '\n\n\n'
  exit 0
fi

active=$(niri msg -j workspaces 2>/dev/null \
  | jq -r --arg o "$out" '
      [.[] | select(.output == $o and (.is_active or .is_focused)) | .idx][0] // empty')

pos=0
for i in "${!idxs[@]}"; do
  if [[ "${idxs[$i]}" == "$active" ]]; then
    pos=$i
    break
  fi
done

visible=()
if (( n == 1 )); then
  visible=("${idxs[0]}")
elif (( n == 2 )); then
  visible=("${idxs[0]}" "${idxs[1]}")
elif (( pos == 0 )); then
  visible=("${idxs[0]}" "${idxs[1]}" "${idxs[2]}")
elif (( pos == n - 1 )); then
  visible=("${idxs[n - 3]}" "${idxs[n - 2]}" "${idxs[n - 1]}")
else
  visible=("${idxs[pos - 1]}" "${idxs[pos]}" "${idxs[pos + 1]}")
fi

slots=("" "" "")
for i in "${!visible[@]}"; do
  (( i < 3 )) && slots[i]=${visible[$i]}
done

printf '%s\n' "${slots[0]}" "${slots[1]}" "${slots[2]}"
