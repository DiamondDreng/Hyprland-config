source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

# Restart waybar with simple command
alias waybar-restart="pkill waybar; setsid waybar > /dev/null 2>&1 & disown"

# User bin directories
fish_add_path "$HOME/.local/bin"
fish_add_path "$HOME/.npm-global/bin"
