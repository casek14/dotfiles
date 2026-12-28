#!/usr/bin/env bash
# Memory used like Activity Monitor's "Memory Used" (app memory + wired + compressed),
# shown as "used / total GB" and a percentage (colored by how full), plus a graph point.

source "$CONFIG_DIR/colors.sh"

total_bytes="$(sysctl -n hw.memsize)"
page_size="$(sysctl -n hw.pagesize)"
used_pages="$(vm_stat | awk -F: '
  /^Anonymous pages/              { anon = $2 }
  /^Pages purgeable/              { purgeable = $2 }
  /^Pages wired down/             { wired = $2 }
  /^Pages occupied by compressor/ { compressed = $2 }
  END { printf "%d", anon - purgeable + wired + compressed }')"

read -r used_gb total_gb percent <<<"$(awk -v u="$used_pages" -v ps="$page_size" -v t="$total_bytes" \
  'BEGIN { used = u * ps; printf "%.1f %.0f %d", used / 2^30, t / 2^30, used * 100 / t }')"

if   [ "$percent" -ge 90 ]; then color=$MAGENTA
elif [ "$percent" -ge 75 ]; then color=$RED
elif [ "$percent" -ge 60 ]; then color=$ORANGE
else                             color=$GREEN
fi

sketchybar --push mem.graph "$(awk -v p="$percent" 'BEGIN { printf "%.2f", p / 100 }')" \
           --set mem.percent label="$percent%" label.color=$color \
           --set mem.top label="$used_gb / $total_gb GB"
