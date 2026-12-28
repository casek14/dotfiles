#!/usr/bin/env bash
# Date and time at the right edge, e.g. "Mon 28. Dec  17:32"

sketchybar --add item calendar right \
           --set calendar icon.padding_right=0 \
                          label.padding_left=10 \
                          padding_left=15 \
                          update_freq=30 \
                          script="$PLUGIN_DIR/calendar.sh"
