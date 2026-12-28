#!/usr/bin/env bash
# Speaker icon for the current volume. $INFO holds the volume on volume_change;
# on startup it is empty, so ask macOS instead.

source "$CONFIG_DIR/icons.sh"

volume="$INFO"
[ -z "$volume" ] && volume="$(osascript -e 'output volume of (get volume settings)')"

case "$volume" in
  [6-9][0-9]|100) icon="$VOLUME_100" ;;
  [3-5][0-9])     icon="$VOLUME_66" ;;
  [1-9]|[1-2][0-9]) icon="$VOLUME_33" ;;
  *)              icon="$VOLUME_0" ;;
esac

sketchybar --set "$NAME" icon="$icon" label="$volume%"
