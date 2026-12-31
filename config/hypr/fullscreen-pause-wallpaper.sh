#!/bin/bash
SOCKET="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"

pause_all() {
    echo '{"command": ["set_property", "pause", true]}' | socat - /tmp/mpv-hdmi.sock 2>/dev/null
    echo '{"command": ["set_property", "pause", true]}' | socat - /tmp/mpv-dp.sock 2>/dev/null
}

resume_all() {
    echo '{"command": ["set_property", "pause", false]}' | socat - /tmp/mpv-hdmi.sock 2>/dev/null
    echo '{"command": ["set_property", "pause", false]}' | socat - /tmp/mpv-dp.sock 2>/dev/null
}

socat -U - UNIX-CONNECT:"$SOCKET" | while read -r line; do
    case "$line" in
        fullscreen\>\>1*) pause_all ;;
        fullscreen\>\>0*) resume_all ;;
    esac
done
