# Out-of-`$HOME` System Files

Because this repository is a bare Git repo with `$HOME` as its work tree, system files under `/usr` and `/etc` cannot be tracked directly. This document records the current reference copies, where they belong, and how to recreate them on a fresh Arch Linux install.

> [!NOTE]
> Verify paths, usernames, and wallpaper locations before installing these on a different machine.

---

## Quick Reference

| Target path | Purpose | Notes |
| --- | --- | --- |
| `/usr/share/wayland-sessions/sway.desktop` | Wayland session entry for display managers | Lists `DesktopNames=sway;wlroots;swayfx` |
| `/usr/local/bin/sway-custom` | Wrapper script for launching Sway with Wayland env vars | Currently exists on disk, not yet referenced by `sway.desktop` |
| `/etc/greetd/config.toml` | `greetd` daemon config | Launches `cage -s -- regreet` on VT 1 |
| `/etc/greetd/regreet.toml` | ReGreet appearance & power commands | Uses Tokyonight wallpaper + WhiteSur/Tela/Bibata/Inter Display |
| `/etc/greetd/regreet.css` | ReGreet GTK stylesheet | Tokyonight Night translucent login card |
| `/usr/share/backgrounds/arch-tokyonight-wallpaper.png` | Login screen wallpaper | Binary asset — copy manually |

---

## 1) Wayland Session Entry

**Path:** `/usr/share/wayland-sessions/sway.desktop`

```ini
[Desktop Entry]
Name=Sway
Comment=An i3-compatible Wayland compositor
Exec=sway
Type=Application
DesktopNames=sway;wlroots;swayfx
```

> [!TIP]
> Package upgrades to `sway` / `swayfx` may overwrite `/usr/share/wayland-sessions/sway.desktop`. If you want to launch through `/usr/local/bin/sway-custom` and avoid pacman overwrites, create a separate entry such as `/usr/share/wayland-sessions/sway-custom.desktop` with `Exec=/usr/local/bin/sway-custom` and a distinct `Name=Sway (Custom)`.

---

## 2) Custom Sway Launch Wrapper

**Path:** `/usr/local/bin/sway-custom` (`chmod +x`)

```bash
#!/usr/bin/env bash
export XDG_CURRENT_DESKTOP=sway
export XDG_SESSION_TYPE=wayland
export QT_QPA_PLATFORM=wayland
export QT_QPA_PLATFORMTHEME=qt6ct
export MOZ_ENABLE_WAYLAND=1
export _JAVA_AWT_WM_NONREPARENTING=1

# Optional: push session env to systemd user session & D-Bus
dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP QT_QPA_PLATFORM MOZ_ENABLE_WAYLAND 2>/dev/null || true

exec sway
```

> [!NOTE]
> At the time of writing, `/usr/share/wayland-sessions/sway.desktop` still runs `Exec=sway` rather than `/usr/local/bin/sway-custom`. Some of these variables (`XDG_CURRENT_DESKTOP`, `QT_QPA_PLATFORMTHEME`, `WAYLAND_DISPLAY`, `SWAYSOCK`) are also exported from `~/.config/sway/config` and `~/.bashrc`.

---

## 3) Display Manager (`greetd` + `cage` + `regreet`)

Install prerequisites:

```bash
sudo pacman -S --needed greetd greetd-regreet cage
```

Enable on boot (only after the config files and wallpaper below are in place):

```bash
sudo systemctl enable greetd
```

### `/etc/greetd/config.toml`

```toml
[terminal]
# The VT to run the greeter on. Can be "next", "current" or a number
# designating the VT.
vt = 1

# The default session, also known as the greeter.
[default_session]

# `agreety` is the bundled agetty/login-lookalike. You can replace `/bin/sh`
# with whatever you want started, such as `sway`.
command = "cage -s -- regreet"

# The user to run the command as. The privileges this user must have depends
# on the greeter. A graphical greeter may for example require the user to be
# in the `video` group.
user = "greeter"
```

### `/etc/greetd/regreet.toml`

```toml
[commands]
reboot = [ "systemctl", "reboot" ]
poweroff = [ "systemctl", "poweroff" ]

[background]
path = "/usr/share/backgrounds/arch-tokyonight-wallpaper.png"
fit = "Cover"

[GTK]
application_prefer_dark_theme = true
cursor_theme_name = "Bibata-Modern-Ice"
font_name = "Inter Display 11"
icon_theme_name = "Tela-circle-purple"
theme_name = "WhiteSur-Dark"
```

### `/etc/greetd/regreet.css`

```css
/* Keep outer and layout containers transparent */
window,
window.background,
window.background > overlay,
window.background > overlay > box,
window.background box,
window.background grid,
window.background frame {
  background: transparent;
  background-image: none;
  margin: 0;
  padding: 0;
  border: none;
  outline: none;
  outline-offset: 0;
  box-shadow: none;
}

/* Main login/clock card at 0.8 opacity */
frame.background {
  background-color: rgba(26, 27, 38, 0.9);
  color: #c0caf5;
  border: 1px solid rgba(122, 162, 247, 0.45);
  border-radius: 14px;
  padding: 20px;
  margin: 12px;
}

/* Inputs, dropdowns, and buttons at 0.8 opacity */
entry,
button,
combobox button {
  margin: 4px 0;
  padding: 8px 12px;
  border-radius: 8px;
  outline: none;
  outline-offset: 0;
  box-shadow: none;
}

entry {
  background-color: rgba(22, 22, 30, 0.8);
  color: #c0caf5;
  border: 1px solid #414868;
}

entry:focus,
entry:focus-within {
  border-color: #7aa2f7;
  outline: none;
  box-shadow: none;
}

button,
combobox button {
  background-color: rgba(36, 40, 59, 0.8);
  color: #c0caf5;
  border: 1px solid #414868;
}

button:hover,
combobox button:hover {
  background-color: rgba(41, 46, 66, 0.8);
  border-color: #7aa2f7;
}

button.suggested-action {
  background-color: rgba(122, 162, 247, 0.8);
  color: #1a1b26;
  border: 1px solid #7aa2f7;
  font-weight: 600;
}
```

### Wallpaper Asset

Copy your wallpaper to `/usr/share/backgrounds/arch-tokyonight-wallpaper.png` (world-readable, `chmod 644`) so the `greeter` user can read it. The same applies to GTK themes, icons, cursors, and fonts referenced in `regreet.toml` — they must be installed system-wide under `/usr/share/...`, not only in `~/.local/share/...`.
