#!/usr/bin/env bash
# Click on the robot icon: focus the first herdr agent that needs action
# (blocked before done) and bring Ghostty, where herdr runs, to the front.

pane="$(herdr agent list 2>/dev/null | jq -r '
  [.result.agents[] | select(.agent_status == "blocked")] +
  [.result.agents[] | select(.agent_status == "done")]
  | .[0].pane_id // empty' 2>/dev/null)"

[ -n "$pane" ] && herdr agent focus "$pane" >/dev/null 2>&1
open -a Ghostty
