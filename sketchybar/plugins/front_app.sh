#!/usr/bin/env bash
# Focused app's icon and name. $INFO holds the app name on front_app_switched;
# on startup it is empty, so ask AeroSpace instead.

app="$INFO"
[ -z "$app" ] && app="$(aerospace list-windows --focused --format '%{app-name}' 2>/dev/null)"
[ -z "$app" ] && exit 0

sketchybar --set "$NAME" label="$app" icon.background.image="app.$app"
