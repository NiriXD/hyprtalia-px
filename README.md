<div align="center">

# 👾 hyprtalia-px

**Tokyo Night Pixel Rice for Arch Linux & Hyprland (`hyprlua`)**

![Arch Linux](https://img.shields.io/badge/OS-Arch_Linux-7aa2f7?style=flat-square&labelColor=1a1b26)
![Hyprland](https://img.shields.io/badge/WM-Hyprland_(hyprlua)-bb9af7?style=flat-square&labelColor=1a1b26)
![Quickshell](https://img.shields.io/badge/Widgets-Quickshell-7dcfff?style=flat-square&labelColor=1a1b26)
![Palette](https://img.shields.io/badge/Palette-Tokyo_Night_Pixel-9ece6a?style=flat-square&labelColor=1a1b26)

![Preview](assets/fastfetch.png)

</div>

---

## ✨ Features

- **Compositor & HUD:** Hyprland (`hyprlua`) paired with a pixel-framed **Waybar** (left time block, center date block, right system HUD).
- **Custom Quickshell Widgets (`0 MB` idle RAM):**
  - **Slanted Wallpaper Carousel (`Super + W`):** Smooth angled preview carousel that swaps wallpapers via `swaybg` and syncs `Hyprlock`.
  - **macOS-Style Control Center:** Click the Waybar power icon to toggle Wi-Fi, Bluetooth, MPD playback, Display brightness, Sound volume, and power actions.
  - **Segmented Pixel OSD:** Floating bottom-center volume and brightness bar triggered by hardware media keys via `pixel-osd`.
- **Terminal & CLI Suite:** `foot` terminal (`Sixel` pixel Arch logo in `fastfetch`), `fish` shell (with `tty1` auto-launch), `starship`, `rmpc`, `btop`, and `cava`.
- **Apps & Notifications:** Crisp `0px` Tokyo Night GTK3 styling for `pcmanfm`, `mako` pixel alerts, `hyprlock`, and `phinger-cursors-light` (`32px`).
- **Power-On Continuity:** Custom `1366x768` 9-slice pixel **GRUB** theme and 16-color Tokyo Night **TTY** `/etc/issue` login console.

## ⌨️ Keybinds

| Shortcut | Action |
| :--- | :--- |
| `Super + W` | Open slanted Quickshell wallpaper carousel |
| `XF86Audio*` / `XF86MonBrightness*` | Adjust volume/brightness with floating Pixel OSD |
| Waybar Power Icon | Toggle macOS-style Tokyo Night Control Center |

## 🚀 Quick Install

```bash
git clone https://github.com/NiriXD/hyprtalia-px.git
cd hyprtalia-px
./install.sh
```

> **Note:** Optional boot assets (`/etc/issue` and the `1366x768` GRUB theme) are stored inside `system/` if you want to apply them manually.
