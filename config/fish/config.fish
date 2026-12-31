source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /home/diamonddreng/.lmstudio/bin
# End of LM Studio CLI section

# Restart waybar with simple command
alias waybar-restart="pkill waybar; setsid waybar > /dev/null 2>&1 & disown"


# Connect to tailscale exit-node and restart qbittorrent
alias qbt-exit-on="sudo tailscale set --exit-node=vnic-e2.tail3c0647.ts.net. && sleep 2 && sudo systemctl restart qbittorrent-nox && echo 'Tailscale exit-node on, qBittorrent restarted'"

# Disconnect from tailscale exit-node
alias qbt-exit-off="sudo tailscale set --exit-node= && echo 'Tailscale exit-node off'"

# Start Mira discord bot
alias mirastart="/home/diamonddreng/E/Projects/LocalAIIntelligence/.venv/bin/python /home/diamonddreng/E/Projects/LocalAIIntelligence/voicechat.py --discord-only"
# Start Mira discord bot with local listening
alias mirastartlocal="/home/diamonddreng/E/Projects/LocalAIIntelligence/.venv/bin/python /home/diamonddreng/E/Projects/LocalAIIntelligence/voicechat.py"

# Hermes Agent command
fish_add_path "$HOME/.local/bin"
