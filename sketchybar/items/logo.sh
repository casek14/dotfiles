#!/usr/bin/env bash
# FreeBSD logo at the left edge, click for a small menu

POPUP_OFF="sketchybar --set logo popup.drawing=off"

sketchybar --add item logo left \
           --set logo icon="$LOGO" \
                      icon.font="$FONT:Bold:18.0" \
                      icon.color=$WHITE \
                      label.drawing=off \
                      padding_right=10 \
                      click_script="sketchybar --set \$NAME popup.drawing=toggle" \
                                                                        \
           --add item logo.prefs popup.logo \
           --set logo.prefs icon="$PREFERENCES" \
                            label="Settings" \
                            click_script="open -a 'System Settings'; $POPUP_OFF" \
                                                                        \
           --add item logo.activity popup.logo \
           --set logo.activity icon="$ACTIVITY" \
                               label="Activity" \
                               click_script="open -a 'Activity Monitor'; $POPUP_OFF" \
                                                                        \
           --add item logo.lock popup.logo \
           --set logo.lock icon="$LOCK" \
                           label="Lock Screen" \
                           click_script="pmset displaysleepnow; $POPUP_OFF"
