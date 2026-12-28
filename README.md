<div align="center">

# hyprtalia-px

**A cohesive, ultra-lightweight Tokyo Night Pixel rice for Arch Linux & Hyprland (`hyprlua`) — built from power-on (`GRUB` + `TTY`) to desktop (`Waybar` + `Quickshell` + `Foot`).**

![Arch Linux](https://img.shields.io/badge/OS-Arch_Linux-7aa2f7?style=flat-square&labelColor=1a1b26)
![Hyprland](https://img.shields.io/badge/WM-Hyprland_(hyprlua)-bb9af7?style=flat-square&labelColor=1a1b26)
![Quickshell](https://img.shields.io/badge/Widgets-Quickshell-7dcfff?style=flat-square&labelColor=1a1b26)
![Palette](https://img.shields.io/badge/Palette-Tokyo_Night_Pixel-9ece6a?style=flat-square&labelColor=1a1b26)
![Idle RAM](https://img.shields.io/badge/Idle_Widgets-0_MB_RAM-e0af68?style=flat-square&labelColor=1a1b26)

<br>

![Desktop Preview](assets/fastfetch.png)

</div>

---

## Overview

**hyprtalia-px** transforms a minimal Arch Linux installation into a sharp, retro-futuristic **Tokyo Night Pixel** workspation without bloated desktop environments or background daemons. Every surface uses `0px` pixel corners, `2px` neon borders, hard `#15161e` offset pixel drop-shadows, and crisp bitmap/monospace typography (`MapleMono NF` & `Terminus`).

All custom overlays (Wallpaper Carousel, Control Center, and Volume/Brightness OSD) are written in **Quickshell QML** as on-demand processes—meaning they consume **0 MB of RAM when idle** and exit cleanly the moment you finish using them.

---

## Color Palette

Every module across Waybar, Foot, Rofi, Quickshell, Mako, GTK3, `btop`, `cava`, `rmpc`, GRUB, and the TTY login console adheres strictly to the **Tokyo Night** palette:

| Role | Hex | RGB | Used In |
| :--- | :--- | :--- | :--- |
| **Base Background** | `#1a1b26` | `rgb(26, 27, 38)` | Foot, Waybar modules, Rofi, Quickshell frames, GTK3, GRUB |
| **Darker Surface** | `#16161e` | `rgb(22, 22, 30)` | Sidebar panels, input fields, slider tracks, Hyprlock inner box |
| **Elevated Card** | `#24283b` | `rgb(36, 40, 59)` | Control Center tiles, selected rows, hover states |
| **Hard Pixel Shadow** | `#15161e` | `rgb(21, 22, 30)` | Offset `3px-4px` pixel shadows behind HUD elements |
| **Electric Blue** | `#7aa2f7` | `rgb(122, 162, 247)` | Primary borders, active Wi-Fi, sound bar, prompt accents |
| **Cyan Accent** | `#7dcfff` | `rgb(125, 207, 255)` | Waybar clock, Hyprlock time, display bar, Bluetooth |
| **Neon Violet** | `#bb9af7` | `rgb(187, 154, 247)` | Waybar date, media card, wallpaper carousel accents |
| **Mint Green** | `#9ece6a` | `rgb(158, 206, 106)` | Memory HUD block, sleep tile, success states |
| **Warm Gold** | `#e0af68` | `rgb(224, 175, 104)` | Battery HUD block, brightness accents, reboot tile |
| **Crimson Alert** | `#f7768e` | `rgb(247, 118, 142)` | Power button, mute state, critical Mako alerts, error prompts |
| **Foreground Text** | `#1a1b26 / #c0caf5` | `rgb(192, 202, 245)` | Primary readable text across terminals and UI |

---

## Component Breakdown

### 1. Compositor, Bar & Lockscreen
* **Hyprland (`~/.config/hypr/hyprland.lua`):** Configured via `hyprlua` with sharp `0px` window rounding, Tokyo Night active/inactive borders, blur tuned for translucent terminals, and custom hardware key bindings.
* **Waybar (`~/.config/waybar/`):** Minimal pixel-art HUD layout with a cyan-bordered **Clock** on the left, a violet-bordered **Date** block in the center, and color-coded **Memory (`#9ece6a`)**, **Volume (`#bb9af7`)**, **Battery (`#e0af68`))), and **Power (`#f7768e`))* blocks on the right.
* **Hyprlock (`~/.config/hypr/hyprlock.conf`):** Blurs your active wallpaper (`~/.cache/lock_bg.png`) behind a `#7dcfff` clock, `#bb9af7` date, and sharp `0px` passcode box.
* **Mako (`~/.config/mako/config`):** Crisp `0px` pixel notification frames with `Terminus Bold` typography and urgency-coded borders (`#7dcfff` low, `#7aa2f7` normal, `#f7768e` critical).

### 2. Custom Quickshell Widgets (`0 MB` Idle RAM)
* **Slanted Wallpaper Carousel (`~/.config/quickshell/wallpaper/shell.qml`):** Triggered via `Super + W`. Displays a smooth horizontal carousel of skewed parallelogram cards from `~/Pictures/Wallpapers`. Pressing `Enter` swaps your wallpaper via `swaybg` and automatically syncs `~/.cache/lock_bg.png` for Hyprlock.
* **macOS-Style Control Center (`~/.config/quickshell/control/shell.qml`):** Triggered by clicking the crimson power icon on Waybar (and dismissed by clicking anywhere outside or pressing `Esc`). Features quick toggles for **Wi-Fi (`nmcli`)** and **Bluetooth (`bluetoothctl`)**, an **MPD / `rmpc` Now Playing** controller (`mpc`), **Wallpapers** & **Mute Audio** buttons, interactive **Display** & **Sound** sliders, and a 4-button power dock (**Lock**, **Sleep**, **Reboot**, **Off**).
* **Segmented Pixel OSD (`~/.config/quickshell/osd/shell.qml` + `~/.local/bin/pixel-osd`):** Floating bottom-center popup with 20 discrete neon pixel blocks that appears for 1.4 seconds whenever you adjust volume or brightness via hardware keys.

### 3. Terminal, CLI & Desktop Apps
* **Foot (`~/.config/foot/foot.ini`):** Lightweight Wayland terminal with `MapleMono NF`, translucent `#1a1b26` background, built-in **Sixel** graphics enabled, and full Tokyo Night palette.
* **Fastfetch (`~/.config/fastfetch/`):** Renders a crisp **Sixel pixel-art Arch Linux logo** (`arch_pixel.png`) alongside a custom double-line Unicode box readout.
* **Fish & Starship (`~/.config/fish/config.fish` & `~/.config/starship.toml`):** Tokyo Night syntax highlighting, minimal two-tone `▪ ~ ❯❯` prompt, and zero-overhead `tty1` auto-launch (`exec start-hyprland`) without needing a Display Manager.
* **Audio & System Monitors:** Custom Tokyo Night themes for **`rmpc`** (MPD client), **`btop`** (square corners + translucent background), and **`cava`** (6-color neon spectrum analyzer).
* **File Manager & Cursor:** Custom GTK3 CSS (`~/.config/gtk-3.0/`) styling **`pcmanfm`** with `0px` corners, `#1a1b26 / #16161e` panes, `Papirus-Dark` icons, and `32px` **`phinger-cursors-light`**.

### 4. Power-On Continuity (`GRUB` + `TTY`)
* **GRUB Theme (`system/tokyo-pixel/`):** Native `1366x768` theme with 9-slice pixel menu frames (`#7aa2f7` border) and selection highlights (`#bb9af7` border).
* **Arch TTU Console (`system/issue`):** Injects 16-color Linux framebuffer escape codes into `/etc/issue` so your raw boot console renders in `#1a1b26` indigo with a two-tone ASCII Arch banner before Hyprland starts.

---

## Keybinds & Controls

| Trigger / Shortcut | Action |
| :--- | :--- |
| **`Super + W`** | Open slanted Quickshell wallpaper carousel (`Left`/`Right` to browse, `Enter` to apply, `Esc` to close) |
| **Waybar Power Icon** | Toggle macOS-style Tokyo Night Pixel Control Center (`Esc` or click outside to close) |
| **`XF86AudioRaiseVolume` / `Lower`** | Adjust sink volume (`±5%`) via `wpctl` and pop up blue Pixel OSD |
| **`XF86AudioMute`** | Toggle audio mute and pop up crimson Pixel OSD |
| **`XF86MonBrightnessUp`l / `Down`** | Adjust backlight brightness (`±5%` via `brightnessctl` and pop up gold Pixel OSD |

---

## Repository Structure

```text
hyprtalia-px/
∜ .config/
│    ├ btop/           # Tokyo Night btop theme & square-corner config
│    ├ cava/           # 6-color neon spectrum visualizer config
│    ├ fastfetch/      # Box layout config + Sixel pixel Arch logo
│    ├ fish/           # Tokyo Night syntax colors & tty1 auto-start
│    ├ foot/           # Translucent Tokyo Night terminal config
│    ├ gtk-3.0/        # 0px pixel GTK3 theme for pcmanfm & apps
│    ├ hypr/           # hyprland.lua & hyprlock.conf
┈    ├ nako/           # Pixel notification daemon config
│    ├ quickshell/     # control/, osd/, and wallpaper/ QML modules
│    ├ rmpc/           # Tokyo Night MPD client theme
┈    ├ rofi/           # Pixel app launcher theme
┈    ├ waybar/         # Top HUD bar config & pixel CSS
┈    └ ctarship.toml   # Minimal Tokyo Night shell prompt
├ .local/bin/
┈    └ cpixel-osd       # Hardware media/brightness key wrapper
├ assets/
│    └ fastfetch.png   # Live desktop showcase screenshot
├ System/
│    ├ issue           # 16-color Tokyo Night TTY login banner
│    └ tokyo-pixel/    # 1366x768 9-slice pixel GRUB theme
├ Wallpapers/         # Curated pixel-art & Tokyo Night wallpapers
├ install.sh          # One-command user config & wallpaper installer
└ README.md
```

---

## Installation

### 1. Required Packages (Arch Linux)
Ensure you have the core Hyprland & Wayland utilities installed:

```bash
sudo pacman -S --needed hyprland waybar foot fish starship fastfetch rofi-wayland mako hyprlock swaybg brightnessctl libpulse mpc rmpc btop cava pcmanfm papirus-icon-theme eza git
```
*(Install `quickshell` and `hyprlua` from the AUR if not already present.)*

### 2. Install User Configs & Wallpapers
```bash
git clone https://github.com/NiriXD/hyprtalia-px.git
cd hyprtalia-px
./install.sh
```

### 3. Optional: Apply Boot & TTY Themes (`GRUB` + `/etc/issue`)
To extend the Tokyo Night Pixel palette to your bootloader and raw TTY login screen:

```bash
# Apply 16-color Tokyo Night TTY login banner
sudo cp -f system/issue /etc/issue

# Apply 1366x768 Tokyo Night Pixel GRUB theme
sudo cp -rf system/tokyo-pixel /boot/grub/themes/
sudo sed -I '/^GRUB_THEME=/d; /^GRUB_GFXMODE=/d' /etc/default/grub
printf '\nGRUB_GFXMODE=1366x768\nGRUB_THEME="/boot/grub/themes/tokyo-pixel/theme.txt"\n' | sudo tee -a /etc/default/grub
sudo grub-mkconfig -o /boot/grub/grub.cfg
```
