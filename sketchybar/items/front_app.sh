#!/usr/bin/env bash
# Chevron, then the focused app's icon and name

sketchybar --add item chevron left \
           --set chevron icon="$CHEVRON" \
                         icon.font="$FONT:Bold:16.0" \
                         label.drawing=off \
                         padding_left=12 \
                         padding_right=6 \
                                                         \
           --add item front_app left \
           --set front_app icon.background.drawing=on \
                           icon.background.image.scale=0.7 \
                           label.font="$FONT:Bold:13.0" \
                           label.padding_left=6 \
                           script="$PLUGIN_DIR/front_app.sh" \
           --subscribe front_app front_app_switched
