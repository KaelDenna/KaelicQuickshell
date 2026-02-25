#!/bin/bash

DEST="$HOME/syncThingServer"

rsync -a "$HOME/.config/quickshell/" "$DEST/quickshell/"
rsync -a "$HOME/.config/hypr/" "$DEST/hypr/"
rsync -a "$HOME/.config/nvim/" "$DEST/nvim/"
rsync -a "$HOME/.config/Wind" "$DEST/Wind/"
rsync -a "$HOME/.config/fish" "$DEST/fish/"
rsync -a "$HOME/.config/obsidian/" "$DEST/obsidian/"
rsync -a "$HOME/.config/pcmanfm/" "$DEST/pcmanfm/"
rsync -a "$HOME/.config/pcmanfm/" "$DEST/pcmanfm/"
rsync -a "$HOME/.config/rofi/" "$DEST/rofi/"
rsync -a "$HOME/.config/waybar-DP-1/" "$DEST/waybar-DP-1/"
rsync -a "$HOME/.config/waybar-HDMI-A-1/" "$DEST/waybar-HDMI-A-1/"
rsync -a "$HOME/.wezterm.lua" "$DEST/wezterm.lua"

rsync -a "$HOME/Notes/" "$DEST/Notes/"

echo ""
