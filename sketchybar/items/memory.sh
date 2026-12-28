#!/usr/bin/env bash
# Memory box, 8 px left of the CPU box: used / total in small text above the used percentage,
# with a graph next to it

sketchybar --add item mem.spacer right \
           --set mem.spacer width=8 \
                            background.padding_left=0 \
                            background.padding_right=0 \
                            icon.drawing=off \
                            label.drawing=off \
                                                         \
           --add item mem.top right \
           --set mem.top label.font="$FONT:Bold:7.0" \
                         label=RAM \
                         icon.drawing=off \
                         width=0 \
                         y_offset=6 \
                         background.padding_right=8 \
                                                         \
           --add item mem.percent right \
           --set mem.percent label.font="$FONT:Bold:12.0" \
                             label=RAM \
                             y_offset=-4 \
                             label.width=40 \
                             label.align=right \
                             icon.drawing=off \
                             background.padding_right=8 \
                             update_freq=5 \
                             script="$PLUGIN_DIR/memory.sh" \
                                                         \
           --add graph mem.graph right 100 \
           --set mem.graph graph.color=$GREEN \
                           graph.fill_color=0x40a6da95 \
                           label.drawing=off \
                           icon.drawing=off \
                           background.padding_left=8 \
                           background.height=22 \
                           background.drawing=on \
                           background.color=$TRANSPARENT \
                                                         \
           --add bracket mem mem.top mem.percent mem.graph \
           --set mem background.color=$TRANSPARENT \
                     background.border_color=$BORDER_COLOR \
                     background.border_width=1 \
                     background.height=30
