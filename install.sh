#!/usr/bin/env bash
set -e
mkdir -p ~/.config ~/.local/bin ~/Pictures/Wallpapers
cp -rf .config/* ~/.config/
cp -rf .local/bin/* ~/.local/bin/
chmod +x ~/.local/bin/pixel-osd
cp -rn Wallpapers/* ~/Pictures/Wallpapers/ 2>/dev/null || true
echo "Installed hyprtalia-px user configs and wallpapers."
