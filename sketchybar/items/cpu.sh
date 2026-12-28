#!/usr/bin/env bash
# CPU box, 12 px left of the status icons: the busiest process in small text
# above the total load, with a graph next to it

sketchybar --add item cpu.spacer right \
           --set cpu.spacer width=12 \
                            background.padding_left=0 \
                            background.padding_right=0 \
                            icon.drawing=off \
                            label.drawing=off \
                                                         \
           --add item cpu.top right \
           --set cpu.top label.font="$FONT:Bold:7.0" \
                         label=CPU \
                         icon.drawing=off \
                         width=0 \
                         y_offset=6 \
                         background.padding_right=8 \
                                                         \
           --add item cpu.percent right \
           --set cpu.percent label.font="$FONT:Bold:12.0" \
                             label=CPU \
                             y_offset=-4 \
                             label.width=40 \
                             label.align=right \
                             icon.drawing=off \
                             background.padding_right=8 \
                             update_freq=2 \
                             script="$PLUGIN_DIR/cpu.sh" \
                                                         \
           --add graph cpu.graph right 100 \
           --set cpu.graph graph.color=$BLUE \
                           graph.fill_color=0x408aadf4 \
                           label.drawing=off \
                           icon.drawing=off \
                           background.padding_left=8 \
                           background.height=22 \
                           background.drawing=on \
                           background.color=$TRANSPARENT \
                                                         \
           --add bracket cpu cpu.top cpu.percent cpu.graph \
           --set cpu background.color=$TRANSPARENT \
                     background.border_color=$BORDER_COLOR \
                     background.border_width=1 \
                     background.height=30
