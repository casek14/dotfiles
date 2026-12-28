#!/usr/bin/env bash
# Grouped status icons, right to left: Homebrew updates, GitHub notifications,
# AI agents in herdr, volume, battery

sketchybar --add item brew right \
           --set brew icon="$PACKAGE" \
                      padding_right=8 \
                      update_freq=1800 \
                      script="$PLUGIN_DIR/brew.sh" \
                                                         \
           --add item github right \
           --set github icon="$GITHUB" \
                        icon.font="$FONT:Bold:16.0" \
                        label="$DOT" \
                        label.drawing=off \
                        label.font="$FONT:Bold:13.0" \
                        label.color=$BADGE_COLOR \
                        label.y_offset=8 \
                        label.padding_left=-5 \
                        label.padding_right=4 \
                        update_freq=180 \
                        script="$PLUGIN_DIR/github.sh" \
                        click_script="open https://github.com/notifications" \
                                                         \
           --add item herdr.done right \
           --set herdr.done width=0 \
                            icon.drawing=off \
                            label="$DOT" \
                            label.drawing=off \
                            label.font="$FONT:Bold:13.0" \
                            label.color=$BADGE_DONE_COLOR \
                            label.y_offset=-8 \
                            label.padding_left=0 \
                            label.padding_right=4 \
                            click_script="$PLUGIN_DIR/herdr_click.sh" \
                                                         \
           --add item herdr right \
           --set herdr icon="$ROBOT" \
                       icon.font="$FONT:Bold:16.0" \
                       label="$DOT" \
                       label.drawing=off \
                       label.font="$FONT:Bold:13.0" \
                       label.color=$BADGE_COLOR \
                       label.y_offset=8 \
                       label.padding_left=-5 \
                       label.padding_right=4 \
                       update_freq=3 \
                       script="$PLUGIN_DIR/herdr.sh" \
                       click_script="$PLUGIN_DIR/herdr_click.sh" \
                                                         \
           --add item volume right \
           --set volume label.drawing=off \
                        script="$PLUGIN_DIR/volume.sh" \
           --subscribe volume volume_change \
                                                         \
           --add item battery right \
           --set battery padding_left=8 \
                         update_freq=120 \
                         script="$PLUGIN_DIR/battery.sh" \
           --subscribe battery system_woke power_source_change \
                                                         \
           --add bracket status brew github herdr.done herdr volume battery \
           --set status background.color=$BACKGROUND_1 \
                        background.height=30
