#!/usr/bin/env bash
# Updates the workspaces space.1 ... space.10 in one sketchybar call:
# shows the workspaces that exist in AeroSpace (persistent, visible or with windows),
# gives the focused number a pastel orange background (with dark text) and shows
# an icon for each app on the workspace.

source "$CONFIG_DIR/plugins/icon_map.sh"

# "name|focused" for every existing workspace, "workspace|app" for every window
workspaces="$(aerospace list-workspaces --all --format '%{workspace}|%{workspace-is-focused}')" || exit 0
windows="$(aerospace list-windows --all --format '%{workspace}|%{app-name}')"

args=()
for sid in 1 2 3 4 5 6 7 8 9 10; do
  state="$(grep "^$sid|" <<<"$workspaces")"
  if [ -z "$state" ]; then
    args+=(--set "space.$sid" drawing=off)
    continue
  fi

  focused=off
  [ "${state#*|}" = "true" ] && focused=on

  icons=""
  while IFS= read -r app; do
    __icon_map "$app"
    icons+=" $icon_result"
  done < <(awk -F'|' -v ws="$sid" '$1 == ws && !seen[$2]++ { print $2 }' <<<"$windows")

  if [ -n "$icons" ]; then
    label=(label="${icons# }" label.drawing=on)
  else
    label=(label.drawing=off)
  fi

  args+=(--set "space.$sid" drawing=on icon.highlight=$focused icon.background.drawing=$focused "${label[@]}")
done

sketchybar "${args[@]}"
