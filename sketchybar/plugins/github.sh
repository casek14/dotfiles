#!/usr/bin/env bash
# GitHub mark with a red dot in its top-right corner when there are unread
# notifications, using the gh CLI login. Grey without the dot if gh fails.
# Click opens github.com/notifications.

source "$CONFIG_DIR/colors.sh"

if ! count="$(gh api 'notifications?per_page=1' --jq 'length' 2>/dev/null)"; then
  sketchybar --set "$NAME" icon.color=$GREY label.drawing=off
  exit 0
fi

dot=off
[ "$count" -gt 0 ] && dot=on

sketchybar --set "$NAME" icon.color=$WHITE label.drawing=$dot
