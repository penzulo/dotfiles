# SwayFX Setup Guide, Quirks & Requirements

Reference documentation for using this **Arch Linux + SwayFX (Tokyonight Night)** desktop setup and avoiding surprises on a fresh machine.

For files outside `$HOME` (`/usr/share/wayland-sessions`, `/usr/local/bin/sway-custom`, `/etc/greetd`), see [system-files.md](system-files.md).

---

## 1) Hard Requirements

### SwayFX (not plain Sway)
`~/.config/sway/config` actively uses **SwayFX-only directives**:
- `corner_radius`
- `shadows`, `shadow_blur_radius`, `shadow_color`
- `blur`, `blur_passes`, `blur_radius`
- `layer_effects` (for `waybar`, `swaync-control-center`, `wofi`, `logout_dialog`)

Even though there is a comment saying `# Uncomment ONLY if using swayfx instead of standard sway`, those directives are **already uncommented**. Running plain `sway` will produce config errors unless you install `swayfx` (AUR) or comment them out.

### `swaylock-effects` (not plain `swaylock`)
`~/.config/swaylock/config` uses live desktop capture and effects (`screenshots`, `effect-scale`, `effect-blur`, `effect-vignette`, `clock`, `indicator-caps-lock`, `fade-in`, `grace`). Plain `swaylock` will reject these options.

### Icons, Themes & Fonts
These assets must be installed (system-wide under `/usr/share/...` if also used by ReGreet):
- **GTK theme:** `WhiteSur-Dark`
- **Icons:** `Tela-circle-purple` (and `Tela-circle-purple-dark` if available)
  - `~/.config/wlogout/style.css` hardcodes SVG paths under `/usr/share/icons/Tela-circle-purple-dark/24/actions/` and `/usr/share/icons/Tela-circle-purple/24/actions/`. Missing icons leave `wlogout` buttons blank.
- **Cursor:** `Bibata-Modern-Ice` (and `Bibata-Modern-Ice-Right` for Sway's `seat0 xcursor_theme`)
- **Fonts:** `JetBrainsMono Nerd Font` and `Inter` / `Inter Display` (`inter-font`), plus `noto-fonts` / `noto-fonts-emoji`
  - Note: Sway and CSS configs reference `Inter Display`, while `~/.config/qt6ct/qt6ct.conf` references `Inter`.

### Runtime Helpers
- `jq` — required by `~/.config/sway/scripts/keybinds.sh`
- `libnotify` (`notify-send`) — used by `reload.sh` and Waybar battery notifications
- `qt6ct` — required for Qt theming (`QT_QPA_PLATFORMTHEME=qt6ct`)
- `wlogout` — power menu
- `impala` (Wi-Fi), `bluetui` (Bluetooth), `wiremix` (audio) — launched in floating Alacritty windows
- `power-profiles-daemon` — drives Waybar's power profile indicator
- `swaync` — notifications and control center
- `kanshi` — automatic monitor profile switching
- `waypaper` + `swaybg` — wallpaper restore (`waypaper --restore`)
- `udiskie` — removable media tray/notifications
- `grim`, `slurp`, `satty` — screenshots
- `mpc` + `mpd` + `ncmpcpp` — music playback & hardware media keys
- `brightnessctl` + `wpctl` (PipeWire/WirePlumber) — brightness and volume keys

---

## 2) Environment & Theming Details

### Session Environment
`~/.config/sway/config` pushes session variables to D-Bus and systemd on startup:

```swayconfig
exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP=sway QT_QPA_PLATFORMTHEME=qt6ct
exec systemctl --user import-environment DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP QT_QPA_PLATFORMTHEME
```

This is required so portals (`xdg-desktop-portal-wlr`, `xdg-desktop-portal-gtk`), screen sharing, PipeWire, and Qt apps launched from menus inherit the Wayland session environment.

### GTK & Qt Theming
- **GTK 3:** `~/.config/gtk-3.0/gtk.css` (custom Tokyonight Night glass styling, especially tailored for Thunar)
- **GTK 4:** `~/.config/gtk-4.0/gtk.css` (Tokyonight Night color definitions)
- **Qt 6:** `~/.config/qt6ct/qt6ct.conf` + `~/.config/qt6ct/colors/Tokyonight-Night.conf`
- **GTK/Cursor/Font gsettings:** Re-applied on every reload via `exec_always` in Sway config
- **Notice:** `QT_QPA_PLATFORMTHEME=qt6ct` is set in both Sway's startup env and `.bashrc`.

---

## 3) How to Use the Setup

### Workspaces
| Workspace | Icon / Purpose | Auto-assigned apps |
| --- | --- | --- |
| `1` | Dev | `helix`, `dev.zed.Zed` |
| `2` | Web | `brave-browser` |
| `3` | System | `thunar`, `yazi`, `btop`, `octopi` |
| `4` | Docs | `ONLYOFFICE` (XWayland class) |
| `5` | Music | `ncmpcpp`, `spotify` |
| `6` | Video | `mpv`, `vlc` |

### Core Keybinds (`$mod` = `Super`)

| Shortcut | Action |
| --- | --- |
| `Super + Return` | Primary terminal (`alacritty`) |
| `Super + Space` | App launcher (`wofi -O alphabetical`) |
| `Super + BackSpace` | Emoji picker (`wofi-emoji`) |
| `Super + Ctrl + h` | Interactive keybind cheat sheet (`~/.config/sway/scripts/keybinds.sh`) |
| `Super + Ctrl + k` | Edit `~/.config/sway/config` in Helix |
| `Super + Ctrl + r` | Validate & reload SwayFX, Waybar, and SwayNC |
| `Super + Ctrl + l` | Lock screen (`swaylock`) |
| `Super + x` | Power menu (`wlogout`) |
| `Super + n` | Toggle SwayNC notification center |
| `Super + Shift + w` | Wallpaper picker (`waypaper`) |
| `Super + b` | Browser (`brave`) |
| `Super + e` / `Super + Shift + e` | File manager (`thunar` / `yazi` in `kitty`) |
| `Super + Escape` | Editor (`helix`) |
| `Super + p` | Bitwarden desktop |
| `Super + c` | Calculator (`qalculate-gtk`) |
| `Super + m` | Music player (`ncmpcpp`) |
| `Ctrl + Shift + Escape` | System monitor (`btop`) |
| `Super + Shift + n` | Wi-Fi TUI (`impala`) |
| `Super + Shift + b` | Bluetooth TUI (`bluetui`) |
| `Ctrl + Shift + a` | Audio mixer TUI (`wiremix`) |
| `Print` / `Shift + Print` | Full screenshot / region screenshot → Satty |

Window management uses Vim-style keys (`h`/`j`/`k`/`l` to focus, `+Shift` to move, `i`/`o` to resize width, `Ctrl+i`/`Ctrl+o` to resize height, `q` kill, `f` fullscreen, `Shift+f` float, `Tab` toggle tabbed/split). Keyboard layout enables `caps:escape`.

### Helper Scripts
- **`~/.config/sway/scripts/keybinds.sh`** — Queries `swaymsg -t get_config -r` via `jq` and pipes all `bindsym` lines into a Wofi dmenu. Always reflects the active config.
- **`~/.config/sway/scripts/reload.sh`** — Runs `sway -C` to validate syntax (sending a critical notification on error), then reloads SwayFX and SwayNC configs/CSS.

### Waybar Interactions
- **CPU** click → opens `btop`
- **Network** click → opens `impala`
- **Volume** click → opens `wiremix`
- **Notification bell** left/right click → toggle panel / toggle Do Not Disturb
- **Power button** click → opens `wlogout`

### Floating Rules Ordering Quirk
In `~/.config/sway/config`, `for_window [floating] move position center` must stay **above** custom-positioned rules (like `system-calendar`, which positions near the cursor and nudges down 25px). Moving it lower will override cursor positioning.

---

## 4) Machine-Specific Settings to Adjust on a New Environment

| File | Setting | What to update |
| --- | --- | --- |
| `~/.config/qt6ct/qt6ct.conf` | `color_scheme_path` | Hardcodes `/home/penzulo/.config/qt6ct/colors/Tokyonight-Night.conf` — change username |
| `~/.config/kanshi/config` | `output eDP-1` / `HDMI-A-1` | Match output names, modes, refresh rates, positions, and scale from `swaymsg -t get_outputs` |
| `~/.config/sway/config` | `bindswitch lid:on/off` | Hardcodes `eDP-1` — update for your internal panel (or remove on desktops) |
| `~/.config/waybar/config.jsonc` | `battery#bat2` and `on-charging-79` | Assumes `BAT0`/`BAT2` and a BIOS charge cap at `79%` — adjust battery device names and cap threshold |
| `~/.config/sway/config` | `seat0 xcursor_theme` | Uses `Bibata-Modern-Ice-Right` (while gsettings/ReGreet use `Bibata-Modern-Ice`) |
| `~/.config/sway/config` | `input type:keyboard` | `xkb_layout us` and `xkb_options caps:escape` |
| `~/.config/sway/config` | `input type:touchpad` | Tap, natural scroll, `dwt`, accel, and `scroll_factor 0.5` |
| `~/.local/bin/...` / `.bashrc` | Hardcoded paths | Replace `/home/penzulo` if your username differs |
| `/etc/greetd/regreet.toml` | `[background].path` | Ensure the wallpaper exists and is readable by the `greeter` user |

---

## 5) Known Quirks & Minor Loose Ends

- **Double reload on `Super + Ctrl + r`:** `~/.config/sway/config` binds `$mod+Control+r reload; exec ~/.config/sway/scripts/reload.sh`. Because `reload` runs first, it reloads Sway before `reload.sh` checks syntax with `sway -C`, and then `reload.sh` runs `swaymsg reload` a second time. Changing the binding to just `exec ~/.config/sway/scripts/reload.sh` makes the syntax check gate the reload cleanly.
- **Missing `mediaplayer.py`:** Waybar's `custom/media` module runs `$HOME/.config/waybar/mediaplayer.py 2> /dev/null`, which is not currently tracked in this repo (it silently fails if absent).
- **Waybar battery `"full"` state type:** In `~/.config/waybar/config.jsonc`, `"full": "79"` is quoted as a string while `"warning": 30` and `"critical": 15` are integers. Verify `on-charging-79` fires as expected on your hardware.
- **`.bashrc` details:**
  - `VISUAL="HELIX"` is uppercase (while `EDITOR="helix"` is lowercase) — tools invoking `$VISUAL` directly may fail to find `HELIX`.
  - The Antigravity CLI installer appended a duplicate `export PATH="/home/penzulo/.local/bin:$PATH"` at the bottom of `.bashrc`.
  - `QT_QPA_PLATFORMTHEME="qt6ct"` is set in `.bashrc`; make sure it stays committed if you rely on it outside Sway's startup env.
- **`sway-custom` not wired up:** `/usr/local/bin/sway-custom` exists on disk, but `/usr/share/wayland-sessions/sway.desktop` currently invokes `Exec=sway` directly. See [system-files.md](system-files.md) for how to wire it up cleanly without pacman overwriting it.
- **`swaylock` idle vs manual lock:** `swayidle` calls `swaylock -f -c 1a1b26` on the 300s timeout and `swaylock -f` before sleep, while `~/.config/swaylock/config` uses `screenshots` blur. Both work with `swaylock-effects`, and `-c` acts as a fallback color.
