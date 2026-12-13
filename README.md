# KDE window toggle (Discord / YouTube Music)

One key press to show or hide an app on KDE Plasma 6 (Wayland):

- App behind other windows or minimized → bring it to the front on the current desktop
- App already in front → minimize it
- App not running → start it

I wrote these myself to jump to Discord (`Meta+D`) and YouTube Music (`Meta+Y`) while gaming, without alt-tabbing.

## How it works

Wayland doesn't let normal programs move other windows, so the toggle runs inside KWin (KDE's window manager):

1. `dc` / `ytm` (Bash functions) load the KWin script over D-Bus (`gdbus`), run it, and unload it
2. The KWin script (`focus-*.js`) walks the window stack from the top, finds the app window and minimizes or activates it
3. If `pgrep` doesn't find the app, the function starts it

## Files

| File | What it does |
|---|---|
| `focus-discord.js` | KWin script: finds Discord by window title |
| `focus-ytm.js` | KWin script: finds YouTube Music ([th-ch/pear desktop app](https://github.com/pear-devs/pear-desktop)) by window class |
| `toggle-functions.sh` | The `dc` and `ytm` Bash functions |

## Setup

1. Copy the `.js` files to `~/.local/bin/`
2. Paste `toggle-functions.sh` into `~/.bashrc`
3. Bind a shortcut to `bash -ic dc` (and `bash -ic ytm`) in System Settings → Shortcuts

Tested on KDE Plasma 6 / KWin 6 (Nobara Linux). KWin 5 uses different window APIs, so it won't work there.
