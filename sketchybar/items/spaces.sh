#!/usr/bin/env bash
# AeroSpace workspaces 1-10 (alt-1 ... alt-0): the number, then the icons of the apps on it.
# The focused workspace number gets a pastel orange background. plugins/aerospace.sh fills them in.
# https://nikitabobko.github.io/AeroSpace/goodies#show-aerospace-workspaces-in-sketchybar

# Events sent by AeroSpace (see aerospace.toml)
sketchybar --add event aerospace_workspace_change \
           --add event aerospace_focus_change

for sid in 1 2 3 4 5 6 7 8 9 10; do
  sketchybar --add item space.$sid left \
             --set space.$sid drawing=off \
                              icon="$sid" \
                              icon.padding_left=10 \
                              icon.padding_right=10 \
                              icon.highlight_color=$BLACK \
                              icon.background.drawing=off \
                              icon.background.color=$ORANGE \
                              icon.background.height=24 \
                              icon.background.corner_radius=9 \
                              label.drawing=off \
                              label.font="sketchybar-app-font:Regular:16.0" \
                              label.padding_left=8 \
                              label.padding_right=10 \
                              label.y_offset=-1 \
                              label.background.drawing=on \
                              label.background.color=$BACKGROUND_2 \
                              label.background.height=24 \
                              label.background.corner_radius=9 \
                              padding_left=0 \
                              padding_right=0 \
                              click_script="aerospace workspace $sid"
done

# Shared dark background behind all workspaces
sketchybar --add bracket spaces '/space\..*/' \
           --set spaces background.color=$BACKGROUND_1 \
                        background.height=30

# Hidden item that updates all workspaces at once
sketchybar --add item aerospace left \
           --set aerospace drawing=off \
                           updates=on \
                           update_freq=10 \
                           script="$PLUGIN_DIR/aerospace.sh" \
           --subscribe aerospace aerospace_workspace_change \
                                 aerospace_focus_change \
                                 front_app_switched \
                                 display_change \
                                 system_woke
