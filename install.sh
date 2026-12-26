#!/bin/sh
# Installs focus mode for your user. Run it again to update. Your settings are never overwritten.
set -e
cd "$(dirname "$0")"

for tool in python3 hyprctl waybar swaync-client notify-send tofi alacritty nvim; do
    command -v "$tool" >/dev/null || echo "Missing: $tool"
done

mkdir -p ~/.local/bin ~/.local/share/focus ~/.config/focus ~/.config/hypr ~/.mozilla/native-messaging-hosts
install -m 755 focus ~/.local/bin/focus
[ -f ~/.config/focus/config.toml ] || cp config.toml ~/.config/focus/config.toml
if [ -f ~/.config/hypr/focus.lua ] && ! cmp -s focus.lua ~/.config/hypr/focus.lua; then
    cp ~/.config/hypr/focus.lua ~/.config/hypr/focus.lua.bak
    echo "Your old focus.lua is now focus.lua.bak"
fi
cp focus.lua ~/.config/hypr/focus.lua
(cd extension && python3 -m zipfile -c ~/.local/share/focus/focus.xpi manifest.json background.js page.html page.js)
cat > ~/.mozilla/native-messaging-hosts/focus.json <<J
{ "name": "focus", "description": "Focus mode", "path": "$HOME/.local/bin/focus", "type": "stdio", "allowed_extensions": ["focus@sherqo"] }
J

echo "Installed. Now do steps 2 to 4 in the README."
echo "The extension file: ~/.local/share/focus/focus.xpi"
