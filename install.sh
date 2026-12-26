#!/bin/sh
# Installs lockin for your user. Run it again to update. Your settings are never overwritten.
set -e
cd "$(dirname "$0")"

for tool in python3 hyprctl waybar swaync-client notify-send tofi alacritty nvim; do
    command -v "$tool" >/dev/null || echo "Missing: $tool"
done

mkdir -p ~/.local/bin ~/.local/share/lockin ~/.config/lockin ~/.config/hypr ~/.mozilla/native-messaging-hosts
install -m 755 lockin ~/.local/bin/lockin
[ -f ~/.config/lockin/config.toml ] || cp config.toml ~/.config/lockin/config.toml
if [ -f ~/.config/hypr/lockin.lua ] && ! cmp -s lockin.lua ~/.config/hypr/lockin.lua; then
    cp ~/.config/hypr/lockin.lua ~/.config/hypr/lockin.lua.bak
    echo "Your old lockin.lua is now lockin.lua.bak"
fi
cp lockin.lua ~/.config/hypr/lockin.lua
(cd extension && python3 -m zipfile -c ~/.local/share/lockin/lockin.xpi manifest.json background.js page.html page.js)
cat > ~/.mozilla/native-messaging-hosts/lockin.json <<J
{ "name": "lockin", "description": "Lockin", "path": "$HOME/.local/bin/lockin", "type": "stdio", "allowed_extensions": ["lockin@sherqo"] }
J

echo "Installed. Now do steps 2 to 4 in the README."
echo "The extension file: ~/.local/share/lockin/lockin.xpi"
