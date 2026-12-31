source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

# Added by LM Studio CLI (lms)
set -gx PATH $PATH ~/.lmstudio/bin
# End of LM Studio CLI section

# Restart waybar with simple command
alias waybar-restart="pkill waybar; setsid waybar > /dev/null 2>&1 & disown"


# Start Mira discord bot
alias mirastart="~/E/Projects/LocalAIIntelligence/.venv/bin/python ~/E/Projects/LocalAIIntelligence/voicechat.py --discord-only"
# Start Mira discord bot with local listening
alias mirastartlocal="~/E/Projects/LocalAIIntelligence/.venv/bin/python ~/E/Projects/LocalAIIntelligence/voicechat.py"

# Hermes Agent command
fish_add_path "$HOME/.local/bin"
fish_add_path "$HOME/.npm-global/bin"
