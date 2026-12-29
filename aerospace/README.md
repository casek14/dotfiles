## AeroSpace
i3-like tiling window manager for macOS. Config: `aerospace.toml` (symlinked to `~/.aerospace.toml`).

#### macOS settings
| Command | What it does |
|---|---|
| `defaults write com.apple.dock expose-group-apps -bool true && killall Dock` | Mission Control groups windows by app. AeroSpace hides inactive workspaces off-screen, so without this their windows show up tiny. |
| `defaults write -g NSAutomaticWindowAnimationsEnabled -bool false` | No zoom-in animation when a window opens (noticeable in Chrome). |
| `defaults write -g NSWindowResizeTime -float 0.001` | Near-instant resize animation in apps that animate it, so retiling feels snappier. |

Apps pick up the `-g` settings after a relaunch (or log out and in).
Undo with `defaults delete com.apple.dock expose-group-apps` or `defaults delete -g <name>`.
