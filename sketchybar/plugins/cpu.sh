#!/usr/bin/env bash
# Total CPU load (colored by how busy), the busiest process "pid %cpu name" and a graph point.

source "$CONFIG_DIR/colors.sh"

cores="$(sysctl -n hw.logicalcpu)"
total="$(ps -A -o %cpu= | awk -v n="$cores" '{ s += $1 } END { v = s / n; if (v > 100) v = 100; printf "%d", v }')"
top="$(ps -Aceo pid=,pcpu=,comm= -r 2>/dev/null | head -1 | awk '{ $1 = $1; print substr($0, 1, 28) }')"

if   [ "$total" -ge 80 ]; then color=$MAGENTA
elif [ "$total" -ge 60 ]; then color=$RED
elif [ "$total" -ge 30 ]; then color=$ORANGE
else                           color=$YELLOW
fi

sketchybar --push cpu.graph "$(awk -v t="$total" 'BEGIN { printf "%.2f", t / 100 }')" \
           --set cpu.percent label="$total%" label.color=$color \
           --set cpu.top label="$top"
