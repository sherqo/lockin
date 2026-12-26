#!/bin/sh
# Removes focus mode. Your settings and notes stay.
[ -x ~/.local/bin/focus ] && ~/.local/bin/focus stop --force
rm -f ~/.local/bin/focus ~/.config/hypr/focus.lua ~/.mozilla/native-messaging-hosts/focus.json \
    ~/.local/share/focus/focus.xpi ~/.cache/focus.json.lock ~/.cache/focus.json.ask
rmdir ~/.local/share/focus 2>/dev/null
echo 'Removed. Now delete require("focus") from hyprland.lua, the custom/focus module from Waybar,'
echo "and the extension from your browser."
