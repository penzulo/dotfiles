# 🖥️ My Arch Linux Rice (Wayland / SwayFX Edition)

[![Arch Linux](https://img.shields.io/badge/OS-Arch%20Linux-%231793d1?logo=arch-linux&logoColor=white)](https://archlinux.org)
[![SwayFX](https://img.shields.io/badge/WM-SwayFX-%232da44e?logo=sway&logoColor=white)](https://github.com/WillPower3309/swayfx)
[![Tokyo Night](https://img.shields.io/badge/Theme-Tokyonight%20Night-%237aa2f7)](https://github.com/folke/tokyonight.nvim)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

A clean, minimal, and keyboard-centric desktop setup for **Arch Linux + SwayFX (Wayland)**.
This configuration is managed as a bare dotfiles repository with a cohesive **Tokyonight Night** glass aesthetic across the compositor, bar, launcher, notifications, lock screen, power menu, GTK 3/4, Qt6, and login greeter.

> [!IMPORTANT]
> **Extra docs:**
> - [docs/sway-setup.md](docs/sway-setup.md) — usage guide, SwayFX requirements, machine-specific quirks, and known loose ends
> - [docs/system-files.md](docs/system-files.md) — reference copies of files outside `$HOME` (`/usr/share/wayland-sessions`, `/usr/local/bin/sway-custom`, `/etc/greetd`)

---

## ✨ Gallery

| Clean Desktop | Application Launcher (Wofi) |
| :---: | :---: |
| ![](Pictures/Screenshots/rice/clean.png) | ![](Pictures/Screenshots/rice/wofi.png) |

| Notifications | Lock Screen |
| :---: | :---: |
| ![](Pictures/Screenshots/rice/dunst.png) | ![](Pictures/Screenshots/rice/lock.png) |

> Screenshots may still reflect the previous theme/notification stack until refreshed.

---

## 🔧 The Stack

### ⚙️ Core System
- **OS** → Arch Linux
- **Display Manager** → `greetd` + `cage` + `regreet` (see [docs/system-files.md](docs/system-files.md))
- **Compositor/WM** → **SwayFX** (Wayland — uses rounded corners, blur, shadows, and `layer_effects`)
- **Bar** → Waybar
- **Launcher** → Wofi
- **Notifications** → SwayNC
- **Power Menu** → wlogout
- **Idle/Lock** → swayidle + swaylock-effects (frosted live-screenshot blur)
- **Wallpaper** → Waypaper (with `swaybg` backend)
- **Display Profiles** → Kanshi (auto display/profile switching)

### 🧰 Apps & Workflow
- **Terminal** → Alacritty (primary), Kitty / Ghostty (secondary)
- **Shell** → Bash + Nushell, Starship prompt, Zoxide
- **Editor** → Helix
- **File Managers** → Yazi (TUI) + Thunar (GUI)
- **Audio** → PipeWire + WirePlumber + `wiremix` (TUI)
- **Network / Bluetooth** → `iwd` + `impala` (TUI) / `iwgtk`, `bluez` + `bluetui` (TUI)
- **Media** → mpd + mpc + ncmpcpp, mpv, vlc
- **Screenshots** → grim + slurp + satty
- **Clipboard** → wl-clipboard
- **Secrets** → Bitwarden desktop app (official GUI)
- **System Utilities** → btop, fastfetch, udiskie, power-profiles-daemon, qalculate-gtk, jq

### 🎨 Theming
- **Color Scheme** → Tokyonight Night (SwayFX, Waybar, SwayNC, Swaylock, Wofi, wlogout, GTK 3/4, Qt6ct, ReGreet)
- **GTK Theme** → `WhiteSur-Dark` (plus custom GTK 3/4 CSS)
- **Qt Theme** → `qt6ct` (`Fusion` + `Tokyonight-Night.conf`)
- **Icons** → `Tela-circle-purple` / `Tela-circle-purple-dark` (used by Sway, Qt6ct, ReGreet, and `wlogout`)
- **Cursor** → `Bibata-Modern-Ice` (`Bibata-Modern-Ice-Right` on Sway `seat0`)
- **Fonts** → `JetBrainsMono Nerd Font` + `Inter` / `Inter Display`

---

## 📂 Dotfiles Layout (Bare Repo)

This repo is managed as a **bare Git repository** with the work tree set to `$HOME`.

- Bare repo: `~/.dotfiles`
- Work tree: `$HOME`
- Alias (available after checkout from `.bashrc`):

```bash
alias dot='git --git-dir="$HOME/.dotfiles" --work-tree="$HOME"'
```

Useful commands:

```bash
dot status
dot ls-files
dot add <file>
dot commit -m "..."
```

> Note: local secrets, caches, and machine-specific state should not be committed. System files outside `$HOME` are documented in [docs/system-files.md](docs/system-files.md).

---

## 📥 Installation (Arch Linux)

> ⚠️ This setup targets **Wayland / SwayFX**. Make sure your GPU drivers and firmware are correctly installed first.

### 1) Install base prerequisites

```bash
sudo pacman -Syu --needed git base-devel
```

### 2) Install an AUR helper (paru)

```bash
git clone https://aur.archlinux.org/paru.git /tmp/paru
cd /tmp/paru
makepkg -si
```

### 3) Install packages

Package names can vary slightly across repos/AUR. Verify with `pacman -Ss <name>` / `paru -Ss <name>` and keep the one that matches your system.

#### Core Wayland desktop & display manager

```bash
sudo pacman -S --needed \
  swaybg swayidle waybar swaync wofi \
  wl-clipboard wl-clip-persist \
  grim slurp satty \
  xdg-desktop-portal xdg-desktop-portal-wlr xdg-desktop-portal-gtk \
  xorg-xwayland qt5-wayland qt6-wayland qt6ct polkit-gnome \
  kanshi brightnessctl playerctl libnotify xdg-user-dirs \
  power-profiles-daemon greetd greetd-regreet cage
```

#### Compositor, lock screen, power menu & wallpaper (AUR / repo)

```bash
paru -S --needed swayfx swaylock-effects wlogout waypaper
```

> `swayfx` is **required** (config uses `corner_radius`, `shadows`, `blur`, and `layer_effects`). `swaylock-effects` is **required** (config uses `screenshots`, blur, vignette, clock, and indicator options).

#### Audio (PipeWire)

```bash
sudo pacman -S --needed \
  pipewire pipewire-alsa pipewire-pulse pipewire-jack wireplumber \
  pavucontrol wiremix
```

#### Network / Bluetooth / storage

```bash
sudo pacman -S --needed \
  iwd iwgtk impala \
  bluez bluez-utils bluetui \
  udiskie udisks2 gvfs gvfs-mtp ntfs-3g
```

#### Terminal / shell / CLI tools

```bash
sudo pacman -S --needed \
  alacritty kitty ghostty \
  bash nushell starship zoxide eza ripgrep fd fzf bat jq less most \
  fastfetch btop htop curl wget unzip zip p7zip rsync \
  man-db man-pages tealdeer
```

#### Editor / dev / VCS

```bash
sudo pacman -S --needed \
  helix git git-delta openssh gnupg pinentry \
  base-devel clang python python-pip \
  docker docker-compose
```

> **Node tooling:** I use **pnpm** (not npm) because it is more space-efficient. Install `pnpm` and use it for global Node-based tools when needed.

#### File manager / media / documents / apps

```bash
sudo pacman -S --needed \
  yazi thunar thunar-archive-plugin thunar-volman tumbler ffmpegthumbnailer \
  mpv vlc mpd mpc ncmpcpp \
  zathura zathura-pdf-mupdf imv \
  qalculate-gtk gsimplecal \
  bitwarden zed octopi
```

#### Fonts / themes / icons / cursor

```bash
sudo pacman -S --needed \
  ttf-jetbrains-mono-nerd inter-font noto-fonts noto-fonts-emoji \
  papirus-icon-theme
```

#### Additional AUR / optional packages

```bash
paru -S --needed \
  tela-circle-icon-theme bibata-cursor-theme whitesur-gtk-theme \
  wofi-emoji \
  brave-bin onlyoffice-bin topgrade \
  pnpm
```

**Notes:**
- `bluetui` and `wiremix` may come from official repos or AUR depending on mirror/version—verify with `pacman -Ss` / `paru -Ss`.
- `bitwarden` is the official GUI client (chosen instead of `pass`/`wofi-pass`/`rbw`).
- `pinentry-gnome3` is the configured pinentry program for GPG; install the package that provides it on your Arch setup.
- `jq` is required by `~/.config/sway/scripts/keybinds.sh`.

---

## 🧩 Apply the Dotfiles

```bash
# Clone as a bare repo
git clone --bare https://github.com/penzulo/dotfiles "$HOME/.dotfiles"

# Use dot directly for the first checkout (alias may not exist yet)
alias dot='git --git-dir="$HOME/.dotfiles" --work-tree="$HOME"'

# Checkout tracked files
dot checkout

# If checkout fails because existing files would be overwritten:
mkdir -p "$HOME/.dotfiles-backup"
dot checkout 2>&1 | grep -E "^\s+\." | awk '{print $1}' | while read -r f; do
  mkdir -p "$HOME/.dotfiles-backup/$(dirname "$f")"
  mv "$HOME/$f" "$HOME/.dotfiles-backup/$f"
done
dot checkout

# Hide untracked files from dot status
dot config --local status.showUntrackedFiles no
```

---

## ⚙️ Post-Install Setup

### Services / user dirs

```bash
xdg-user-dirs-update
mkdir -p ~/Pictures/Screenshots ~/Music/playlists

# PipeWire is usually socket-activated, but enabling is fine
systemctl --user enable --now pipewire pipewire-pulse wireplumber

# Optional / system services
systemctl --user enable --now mpd
sudo systemctl enable --now bluetooth iwd power-profiles-daemon
sudo systemctl enable greetd   # only after setting up /etc/greetd (see docs/system-files.md)
```

### System files outside `$HOME`

Recreate `/usr/share/wayland-sessions/sway.desktop`, `/usr/local/bin/sway-custom` (optional), and `/etc/greetd/*` using [docs/system-files.md](docs/system-files.md).

### Wallpapers / themes / cursors

- ReGreet expects a world-readable wallpaper at `/usr/share/backgrounds/arch-tokyonight-wallpaper.png`.
- Waypaper restores your desktop wallpaper with `waypaper --restore` on Sway startup.
- Install themes, icons, cursors, and fonts system-wide under `/usr/share/...` if you use ReGreet:
  - `WhiteSur-Dark`
  - `Tela-circle-purple` / `Tela-circle-purple-dark` (also required by `wlogout` CSS)
  - `Bibata-Modern-Ice` / `Bibata-Modern-Ice-Right`
  - `Inter` / `Inter Display` and `JetBrainsMono Nerd Font`

### GPG / SSH (manual import required)

> **Important:** You must manually import your **SSH keys** and **GPG keys** on a new machine.

- GPG agent config is tracked (`~/.gnupg/gpg-agent.conf`) and uses `pinentry-gnome3`.
- After importing keys, verify:

```bash
gpg --list-keys
gpg --list-secret-keys
ssh-add -l   # when using gpg-agent SSH support
which pinentry-gnome3
```

### Kanshi / display outputs

Check connected outputs and update `~/.config/kanshi/config` (and `bindswitch lid:on/off` in `~/.config/sway/config`):

```bash
swaymsg -t get_outputs
```

### Qt6 theming

Update `color_scheme_path` in `~/.config/qt6ct/qt6ct.conf` if your username is not `penzulo`. `QT_QPA_PLATFORMTHEME=qt6ct` is exported in both `.bashrc` and Sway's D-Bus/systemd startup lines.

---

## 🧠 Helix Language Servers / Formatters

Install the tools used by `~/.config/helix/languages.toml` to avoid broken editor features.

| Language / Feature | Tool(s) | Notes |
| --- | --- | --- |
| C / C++ | `clangd`, `clang-format` | from `clang` package |
| Python | `ty`, `ruff` | `ty` may be installed manually; `ruff` from pacman |
| JS / TS / JSX / TSX | `vtsls`, `biome` | install via pnpm/global package or system package (prefer pnpm for Node tools) |
| JSON / JSONC | `vscode-json-languageserver`, `biome` | JSON LSP is commonly in `vscode-langservers-extracted` |
| Markdown | `marksman`, `markdown-oxide`, `rumdl` | install the ones you actually use |
| TOML | `tombi`, `taplo` (optional) | `tombi` may be installed manually |
| Protobuf | `protobuf-lsp` | confirm package/binary name on your system |

After installing, check:

```bash
hx --health
hx --health python
hx --health typescript
```

---

## 💡 Quick Keybinds

Press **`Super + Ctrl + h`** at any time for the live Wofi keybind cheat sheet parsed straight from your active Sway config.

- **`Super + Return`** → Terminal (Alacritty)
- **`Super + Space`** → Wofi launcher
- **`Super + x`** → Power menu (`wlogout`)
- **`Super + Ctrl + r`** → Reload SwayFX, Waybar & SwayNC
- **`Super + Ctrl + l`** → Lock screen (`swaylock-effects`)
- **`Super + n`** → SwayNC notification center
- **`Super + p`** → Bitwarden desktop
- **`Super + Shift + w`** → Waypaper
- **`Super + Shift + n`** → Wi-Fi TUI (`impala`)
- **`Super + Shift + b`** → Bluetooth TUI (`bluetui`)
- **`Ctrl + Shift + a`** → Audio mixer TUI (`wiremix`)
- **`Print` / `Shift + Print`** → Full screenshot / region screenshot → Satty

See [docs/sway-setup.md](docs/sway-setup.md) for the full workflow, scripts, and quirks, or `~/.config/sway/config` for every binding.

---

## 🛠️ Local Scripts

**Tracked in `~/.local/bin/`:**
- `git-pretty-status` — git status helper
- `songinfo` — now-playing helper
- `taskadd` — Taskwarrior helper
- `wofi-power-menu-local` — legacy Wofi power menu (superseded by `wlogout`)

**Tracked in `~/.config/sway/scripts/`:**
- `keybinds.sh` — live Wofi keybind cheat sheet (`swaymsg` + `jq`)
- `reload.sh` — syntax-checks and reloads SwayFX, Waybar, and SwayNC

---

## ⚠️ Known Manual / Machine-Specific Notes

See [docs/sway-setup.md#4-machine-specific-settings-to-adjust-on-a-new-environment](docs/sway-setup.md#4-machine-specific-settings-to-adjust-on-a-new-environment) and [docs/sway-setup.md#5-known-quirks--minor-loose-ends](docs/sway-setup.md#5-known-quirks--minor-loose-ends) for the full checklist, including:
- Hardcoded `/home/penzulo` paths (e.g., `qt6ct.conf`, `.bashrc`)
- Laptop-specific `kanshi` outputs, lid switch (`eDP-1`), and Waybar `BAT0`/`BAT2` + `79%` charge-cap notifications
- External system files under `/usr/share/wayland-sessions`, `/usr/local/bin/sway-custom`, and `/etc/greetd`
- Docker is in the package list, but enabling/group setup is left manual

---

## 📝 License

MIT — feel free to reuse or adapt.
