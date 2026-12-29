## SketchyBar
Top bar for AeroSpace, styled after [FelixKratz's bar](https://github.com/FelixKratz/SketchyBar/discussions/47#discussioncomment-4119308).
Config: `sketchybarrc`, `items/`, `plugins/` (this folder is symlinked to `~/.config/sketchybar`). AeroSpace starts it.

![SketchyBar](bar.png)

#### What the bar shows (left to right)
- **FreeBSD logo**: click for Settings, Activity Monitor and Lock Screen.
- **Workspaces**: AeroSpace workspaces with icons of their apps, the focused one on orange. Click to switch.
- **Front app**: icon and name of the focused app.
- **RAM**: usage graph, used / total GB and percent.
- **CPU**: usage graph, top process (PID, CPU %, name) and total percent.
- **Battery**: charge in percent, lightning icon while charging.
- **Volume**: speaker icon by volume level.
- **Robot**: herdr AI agents. Pink while working, yellow dot = needs input, green dot = finished. Click to jump to that agent.
- **GitHub**: yellow dot = unread notifications (checked every 3 min). Click to open them.
- **Package**: number of outdated Homebrew packages (local check every 30 min, no `brew update`).
- **Date and time**.
