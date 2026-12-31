# HyprlandConfig

My Hyprland (Lua config) desktop on Arch / CachyOS, 2 monitors (HDMI-A-1 + DP-1, 2560x1440@144).

```
config/       -> copy each folder into ~/.config/  (hypr, waybar, wofi, alacritty, fastfetch,
                 gtk-3.0, gtk-4.0, qt6ct, fish, btop, cachyos, cachyos-hello.json)
wallpapers/   -> copy to ~/Videos/wallpapers/  (live wallpapers used by mpvpaper)
```

Paths in the configs use `~` so they work for any user. Personal-only items were removed or are marked below.

## Install

```sh
git clone <this repo> && cd HyprlandConfig
mkdir -p ~/.config ~/Videos/wallpapers
cp -r config/{hypr,waybar,wofi,alacritty,fastfetch,gtk-3.0,gtk-4.0,qt6ct,fish,btop} ~/.config/
cp -r wallpapers/. ~/Videos/wallpapers/
chmod +x ~/.config/hypr/*.sh
# qt6ct does not expand "~" in color_scheme_path, so write the real path:
sed -i "s|^color_scheme_path=~|color_scheme_path=$HOME|" ~/.config/qt6ct/qt6ct.conf
```

`config/cachyos` and `config/cachyos-hello.json` (CachyOS Hello / cachyos-pi state) are only relevant on CachyOS and can be skipped.

## Packages (Arch Linux)

Official repos (`pacman -S`):

```sh
sudo pacman -S --needed \
  hyprland hyprlock hypridle hyprpolkitagent xdg-desktop-portal-hyprland \
  waybar mako wofi alacritty dolphin firefox \
  mpv socat \
  grim slurp wl-clipboard cliphist \
  brightnessctl playerctl wireplumber pipewire pipewire-pulse pavucontrol easyeffects \
  qt6ct breeze breeze-gtk breeze-icons kde-gtk-config \
  ttf-jetbrains-mono-nerd awesome-terminal-fonts noto-fonts \
  fish fastfetch btop flatpak
```

AUR (`yay -S` / `paru -S`). On CachyOS these come from its own repo, on plain Arch they are AUR:

| Package | Used for |
|---|---|
| `mpvpaper` | live video wallpapers (`random-wallpaper.sh`) |
| `fish-pure-prompt` | fish prompt (`pure_*` settings in `fish_variables`) |
| `fish-autopair` | fish bracket/quote autopair |
| `ocean-sound-theme` | GTK sound theme `ocean` (optional) |

Flatpak: `flatpak install flathub dev.vencord.Vesktop` (Discord client, autostarted by `hyprland.lua`).

Outside pacman:
- `uv` (https://docs.astral.sh/uv/): `fish/conf.d/uv.env.fish` sources `~/.local/bin/env.fish`, which `uv` creates. Skip if you don't use it.

### What needs what

| Config | Packages |
|---|---|
| `hypr/hyprland.lua` | `hyprland`, `hyprpolkitagent`, `xdg-desktop-portal-hyprland`, `waybar`, `mako`, `hypridle`, `cliphist` + `wl-clipboard`, `wofi`, `alacritty`, `dolphin`, `firefox`, `grim` + `slurp`, `brightnessctl`, `playerctl`, `wireplumber` (`wpctl`), `easyeffects`, Vesktop (flatpak). Optional: `hyprshutdown` (AUR) for a clean exit on `SUPER+M`; without it the bind falls back to `hyprctl`. |
| `hypr/random-wallpaper.sh`, `fullscreen-pause-wallpaper.sh` | `mpvpaper`, `mpv`, `socat`. Wallpapers are picked from `~/Videos/wallpapers` (`.mp4/.webm/.gif` only, so the `.mkv` file is never chosen). Monitor names `HDMI-A-1` / `DP-1` are hardcoded. |
| `hypr/hyprlock.conf` | `hyprlock`, `ttf-jetbrains-mono-nerd` |
| `hypr/hypridle.conf` | `hypridle`, `brightnessctl` |
| `waybar/` | `waybar`, `pavucontrol`, `playerctl`, `ttf-jetbrains-mono-nerd`, `awesome-terminal-fonts` (FontAwesome) |
| `wofi/` | `wofi` |
| `alacritty/` | `alacritty` (font `monospace`) |
| `gtk-3.0`, `gtk-4.0`, `qt6ct` | `breeze`, `breeze-gtk`, `breeze-icons`, `kde-gtk-config`, `qt6ct`, `noto-fonts` |
| `fastfetch/` | `fastfetch` |
| `fish/` | `fish`, `fish-pure-prompt`, `fish-autopair`; `config.fish` sources `cachyos-fish-config` (CachyOS only: remove that line on plain Arch) |
| `btop/` | `btop` |

## Things to adjust on your machine

- **Monitors**: `hyprland.lua` hardcodes `HDMI-A-1` (left) and `DP-1` (right) at 2560x1440@144. Run `hyprctl monitors` and edit, and edit the two names in `random-wallpaper.sh`.
- **Waybar temperatures**: the CPU module reads the `coretemp` hwmon (Intel) and the GPU module reads the `gigabyte_wmi` hwmon (Gigabyte board sensor), so they show nothing on other hardware. Edit `custom/cpu-temp` / `custom/gpu` in `waybar/config.jsonc`.
- **Autostart** in `hyprland.lua`: `easyeffects` and Vesktop are personal apps; remove them if you don't want them. `hypr/hyprland.conf` is a leftover `exec-once` for `asm-gui` (Arctis Sound Manager) and is not used by the Lua config.
- **fish personal items** (won't work without the same projects): `mirastart` / `mirastartlocal` aliases (`~/E/Projects/LocalAIIntelligence`), `hermes-up` (needs `~/basalt` and `hermes`), `lmclaude` (LM Studio + Claude CLI), `~/.lmstudio/bin` in PATH. The tailscale/qBittorrent aliases were removed.
- **fish PATH**: `~/.local/bin` and `~/.npm-global/bin` are added in `config.fish` (previously stored in `fish_variables`).
- Cursor theme `breeze_cursors` is set in `hyprland.lua` and GTK; it ships with `breeze`.
