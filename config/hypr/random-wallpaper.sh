#!/bin/bash
WALLPAPER_DIR="$HOME/Videos/wallpapers"
WALLPAPER=$(find "$WALLPAPER_DIR" -type f \( -iname "*.mp4" -o -iname "*.webm" -o -iname "*.gif" -o -iname "*.mkv" \) | shuf -n 1)

pkill mpvpaper 2>/dev/null
rm -f /tmp/mpv-hdmi.sock /tmp/mpv-dp.sock

mpvpaper -o "no-audio loop --input-ipc-server=/tmp/mpv-hdmi.sock" HDMI-A-1 "$WALLPAPER" &
mpvpaper -o "no-audio loop --input-ipc-server=/tmp/mpv-dp.sock" DP-1 "$WALLPAPER" &
