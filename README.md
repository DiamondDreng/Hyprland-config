# Hyprland-config

Hyprland (Lua config) desktop for Arch Linux and CachyOS: Waybar, Wofi, Mako, Hyprlock/Hypridle, Alacritty, fish, plus live video wallpapers.

![Screenshot](docs/screenshot.png)

## Contents

| Path | Config for |
|---|---|
| `config/hypr/` | Hyprland (`hyprland.lua`), Hyprlock, Hypridle, wallpaper scripts |
| `config/waybar/` | Waybar bar and power menu |
| `config/wofi/` | Wofi launcher |
| `config/alacritty/` | Alacritty terminal |
| `config/fish/` | fish shell |
| `config/fastfetch/` | fastfetch |
| `config/btop/` | btop |
| `config/gtk-3.0/`, `config/gtk-4.0/`, `config/qt6ct/` | Breeze dark GTK/Qt theme, cursor and icons |
| `config/cachyos/`, `config/cachyos-hello.json` | CachyOS Hello settings (CachyOS only, optional) |
| `docs/` | README screenshot |
| `wallpapers/` | Live wallpapers, used by `mpvpaper` |

## Install

1. Install the packages for your distro (below).
2. Copy the configs and wallpapers:

```sh
git clone https://github.com/DiamondDreng/Hyprland-config.git && cd Hyprland-config
mkdir -p ~/.config ~/Videos/wallpapers
cp -r config/{hypr,waybar,wofi,alacritty,fastfetch,gtk-3.0,gtk-4.0,qt6ct,fish,btop} ~/.config/
cp -r wallpapers/. ~/Videos/wallpapers/
chmod +x ~/.config/hypr/*.sh
# qt6ct needs an absolute path for its color scheme:
sed -i "s|^color_scheme_path=~|color_scheme_path=$HOME|" ~/.config/qt6ct/qt6ct.conf
```

3. Log in to Hyprland.

## Packages

### Arch Linux

Official repos:

```sh
sudo pacman -S --needed \
  hyprland hyprlock hypridle hyprpolkitagent xdg-desktop-portal-hyprland hyprshutdown \
  waybar mako wofi alacritty dolphin firefox \
  mpv socat \
  grim slurp wl-clipboard cliphist \
  brightnessctl playerctl wireplumber pipewire pipewire-pulse pavucontrol easyeffects \
  qt6ct breeze breeze-gtk breeze-icons kde-gtk-config \
  ttf-jetbrains-mono-nerd awesome-terminal-fonts noto-fonts ocean-sound-theme \
  fish fastfetch btop flatpak
```

AUR (`yay -S` / `paru -S`):

```sh
yay -S mpvpaper fish-pure-prompt fish-autopair
```

`config.fish` sources `cachyos-fish-config`, which only exists on CachyOS. On Arch, delete the first line of `~/.config/fish/config.fish`.

### CachyOS

Everything is in the CachyOS repos, no AUR needed:

```sh
sudo pacman -S --needed \
  hyprland hyprlock hypridle hyprpolkitagent xdg-desktop-portal-hyprland hyprshutdown \
  waybar mako wofi alacritty dolphin firefox \
  mpv socat mpvpaper \
  grim slurp wl-clipboard cliphist \
  brightnessctl playerctl wireplumber pipewire pipewire-pulse pavucontrol easyeffects \
  qt6ct breeze breeze-gtk breeze-icons kde-gtk-config \
  ttf-jetbrains-mono-nerd awesome-terminal-fonts noto-fonts ocean-sound-theme \
  fish fish-pure-prompt fish-autopair cachyos-fish-config fastfetch btop flatpak
```

### Both

Vesktop (autostarted by `hyprland.lua`):

```sh
flatpak install flathub dev.vencord.Vesktop
```

Optional: [`uv`](https://docs.astral.sh/uv/), sourced by `fish/conf.d/uv.env.fish`.

### What uses what

| Config | Packages |
|---|---|
| `hypr/hyprland.lua` | `hyprland`, `hyprpolkitagent`, `xdg-desktop-portal-hyprland`, `waybar`, `mako`, `hypridle`, `cliphist`, `wl-clipboard`, `wofi`, `alacritty`, `dolphin`, `firefox`, `grim`, `slurp`, `brightnessctl`, `playerctl`, `wireplumber`, `easyeffects`, Vesktop; `hyprshutdown` (optional, clean exit on `SUPER+M`) |
| `hypr/random-wallpaper.sh`, `hypr/fullscreen-pause-wallpaper.sh` | `mpvpaper`, `mpv`, `socat` |
| `hypr/hyprlock.conf` | `hyprlock`, `ttf-jetbrains-mono-nerd` |
| `hypr/hypridle.conf` | `hypridle`, `brightnessctl` |
| `waybar/` | `waybar`, `pavucontrol`, `playerctl`, `ttf-jetbrains-mono-nerd`, `awesome-terminal-fonts` |
| `wofi/` | `wofi` |
| `alacritty/` | `alacritty` |
| `gtk-3.0/`, `gtk-4.0/`, `qt6ct/` | `breeze`, `breeze-gtk`, `breeze-icons`, `kde-gtk-config`, `qt6ct`, `noto-fonts`, `ocean-sound-theme` |
| `fastfetch/` | `fastfetch` |
| `fish/` | `fish`, `fish-pure-prompt`, `fish-autopair`, `cachyos-fish-config` (CachyOS) |
| `btop/` | `btop` |

## Usage notes

- **Wallpapers**: `random-wallpaper.sh` picks a random `.mp4`, `.webm`, `.gif` or `.mkv` from `~/Videos/wallpapers` at login and plays it on both monitors; `fullscreen-pause-wallpaper.sh` pauses it while a window is fullscreen. Add your own videos to that folder.
- **Monitors**: `hyprland.lua` configures `HDMI-A-1` (left) and `DP-1` (right) at 2560x1440@144, and `random-wallpaper.sh` uses the same two names. Find yours with `hyprctl monitors` and edit both files.
- **Waybar temperatures**: the CPU module reads the `coretemp` hwmon sensor and the GPU module reads `gigabyte_wmi`. Edit `custom/cpu-temp` and `custom/gpu` in `waybar/config.jsonc` for other hardware.
- **Autostart**: `easyeffects` and Vesktop are started in `hyprland.lua`; remove those lines if you don't use them. `hypr/hyprland.conf` only autostarts `asm-gui` (Arctis Sound Manager).
- **Keybinds**: see the `hl.bind` lines in `hyprland.lua` (`SUPER+Q` terminal, `SUPER+E` files, `SUPER+A` launcher, `SUPER+L` lock, `SUPER+F` Firefox, `SUPER+V` clipboard history, `SUPER+SHIFT+S` screenshot).
- **fish**: `~/.local/bin` and `~/.npm-global/bin` are added to PATH; `waybar-restart` restarts Waybar.

## License

[MIT](LICENSE) for the configs and scripts. The videos in `wallpapers/` are third-party works and remain under their original creators' terms.
