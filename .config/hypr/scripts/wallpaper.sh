#!/usr/bin/env bash
pkill -f "quickshell.*wallpaper" 2>/dev/null && exit 0
qs -p "$HOME/.config/quickshell/wallpaper"
