# lockin

A focus mode for Hyprland and Zen Browser. Say what you're doing and for how long, and your work workspaces stay clean until the time is up.

## What it does

- Turns on do-not-disturb and shows the task and time left in Waybar.
- Keeps you on your work workspaces (1 to 3). One "parking" workspace (10) is for everything else. The others are closed.
- Blocks the sites you choose. Sends others, like YouTube and WhatsApp, to the parking workspace, where music keeps playing.
- Gives sites or apps a number of minutes per hour, counted only while you look at them.
- Opens a notes file for the task, showing where you stopped last time.
- Makes stopping early a bit annoying: wait 10 seconds, then type why.

## You need

- Hyprland with a Lua config (tested on 0.57)
- Waybar, swaync, tofi, libnotify, Alacritty, Neovim, Python 3.11 or newer
- [Zen Browser](https://zen-browser.app) for the website rules

## Install

**1. Get it**

```sh
git clone https://github.com/sherqo/lockin
cd lockin
./install.sh
```

**2. Hyprland.** Add this line to `~/.config/hypr/hyprland.lua`, then run `hyprctl reload`:

```lua
require("lockin")
```

**3. Waybar.** Add `"custom/lockin"` to one of your module lists and this to the config, then restart Waybar:

```jsonc
"custom/lockin": {
  "exec": "~/.local/bin/lockin bar",
  "return-type": "json",
  "escape": true,
  "hide-empty-text": true,
  "interval": 1,
  "on-click": "~/.local/bin/lockin stop",
  "on-scroll-up": "~/.local/bin/lockin more",
},
```

**4. Zen**

1. In `about:config`, set `xpinstall.signatures.required` to `false`.
2. There too, set `zen.window-sync.sync-only-pinned-tabs` to `true`.
3. Restart Zen.
4. In `about:addons`, click the gear, choose **Install Add-on From File**, and pick `~/.local/share/lockin/lockin.xpi` (press Ctrl+H to see hidden folders).

The first setting lets Zen install **any** unsigned extension, not only this one. The second stops Zen from mirroring normal tabs between windows.

## Use it

| To | Do |
|---|---|
| Start | SUPER + period |
| Open the notes | SUPER + SHIFT + period |
| Add a minute | scroll up on the timer |
| Stop early | SUPER + period, or click the timer |
| Stop right now | `~/.local/bin/lockin stop --force` |

## Settings

`~/.config/lockin/config.toml` holds the workspaces, blocked and parking sites and apps, minutes per hour. Notes go to `lockin/` inside your Documents folder, as set in `~/.config/user-dirs.dirs`; set `folder` under `[notes]` to use another place. Changes apply from the next session.

## Limits

This helps you keep your word to yourself. It isn't a lock.

- Private windows and other browsers aren't covered.
- Special (hidden) workspaces aren't treated as work workspaces.
- Pinned and Essential tabs aren't moved, because moving unpins them.
- A video playing on the parking screen while you type elsewhere uses no minutes.

## Remove

```sh
./uninstall.sh
```
