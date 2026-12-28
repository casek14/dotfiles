#!/usr/bin/env bash
# AI agents in herdr (https://herdr.dev) on the robot icon:
#   pink robot:           at least one agent is working
#   yellow, top right:    an agent needs action (blocked, e.g. a question or permission)
#   green, bottom right:  an agent finished its prompt (done)
# Grey icon when herdr isn't running. Uses herdr's local socket, no network.

source "$CONFIG_DIR/colors.sh"

if ! json="$(herdr agent list 2>/dev/null)" ||
   ! statuses="$(jq -r '.result.agents[].agent_status' <<<"$json" 2>/dev/null)"; then
  sketchybar --set herdr icon.color=$GREY label.drawing=off \
             --set herdr.done label.drawing=off
  exit 0
fi

blocked=off
grep -qx 'blocked' <<<"$statuses" && blocked=on
finished=off
grep -qx 'done' <<<"$statuses" && finished=on
color=$WHITE
grep -qx 'working' <<<"$statuses" && color=$AGENT_WORKING_COLOR

sketchybar --set herdr icon.color=$color label.drawing=$blocked \
           --set herdr.done label.drawing=$finished
