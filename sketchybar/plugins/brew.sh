#!/usr/bin/env bash
# Number of outdated Homebrew packages. Doesn't run `brew update` itself,
# so the count refreshes after your own brew update/upgrade.

count="$(HOMEBREW_NO_AUTO_UPDATE=1 brew outdated --quiet 2>/dev/null | wc -l | tr -d ' ')"

sketchybar --set "$NAME" label="$count"
