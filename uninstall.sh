#!/bin/sh
# Removes lockin. Your settings and notes stay.
[ -x ~/.local/bin/lockin ] && ~/.local/bin/lockin stop --force
rm -f ~/.local/bin/lockin ~/.config/hypr/lockin.lua ~/.mozilla/native-messaging-hosts/lockin.json \
    ~/.local/share/lockin/lockin.xpi ~/.cache/lockin.json.lock ~/.cache/lockin.json.ask
rmdir ~/.local/share/lockin 2>/dev/null
echo 'Removed. Now delete require("lockin") from hyprland.lua, the custom/lockin module from Waybar,'
echo "and the extension from your browser."
