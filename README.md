# 🖥️ My Arch Linux Rice (Wayland Edition)

[![Arch Linux](https://img.shields.io/badge/OS-Arch%20Linux-%231793d1?logo=arch-linux&logoColor=white)](https://archlinux.org)
[![Sway](https://img.shields.io/badge/WM-Sway-%232da44e?logo=sway&logoColor=white)](https://swaywm.org)
[![Gruvbox](https://img.shields.io/badge/Theme-Gruvbox%20Dark-%23b57614)](https://github.com/morhetz/gruvbox)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

A clean, minimal, and keyboard-centric desktop setup for **Arch Linux + Sway (Wayland)**.
This configuration is managed as a bare dotfiles repository and aims for a cohesive **Gruvbox Dark** workflow with practical defaults.

---

## ✨ Gallery

| Clean Desktop | Application Launcher (Wofi) |
| :---: | :---: |
| ![](Pictures/Screenshots/rice/clean.png) | ![](Pictures/Screenshots/rice/wofi.png) |

| Notifications (SwayNC) | Lock Screen |
| :---: | :---: |
| ![](Pictures/Screenshots/rice/dunst.png) | ![](Pictures/Screenshots/rice/lock.png) |

> Screenshot filenames are kept as-is; the notifications screenshot may still show the old stack name.

---

## 🔧 The Stack

### ⚙️ Core System
- **OS** → Arch Linux
- **Compositor/WM** → Sway (Wayland)
- **Bar** → Waybar
- **Launcher** → Wofi (with a local power menu script)
- **Notifications** → SwayNC
- **Idle/Lock** → swayidle + swaylock-effects
- **Wallpaper** → Waypaper (with `swaybg` backend)
- **Display Profiles** → Kanshi (auto display/profile switching)

### 🧰 Apps & Workflow
- **Terminal** → Alacritty (primary), Kitty / Ghostty (secondary)
- **Shell** → Bash + Nushell, Starship prompt, Zoxide
- **Editor** → Helix
- **File Managers** → Yazi (TUI) + Thunar (GUI)
- **Audio** → PipeWire + WirePlumber
- **Media** → mpd + mpc + ncmpcpp, mpv
- **Screenshots** → grim + slurp + satty
- **Clipboard** → wl-clipboard
- **Secrets** → Bitwarden desktop app (official GUI)
- **System Utilities** → btop, fastfetch, udiskie, iwgtk/impala, qalculate-gtk

### 🎨 Theming
- **Color Scheme** → Gruvbox Dark
- **GTK Theme** → WhiteSur-Dark (as configured in Sway)
- **Icons** → Tela Circle / Papirus (where configured)
- **Cursor** → Bibata Modern Ice
- **Fonts** → JetBrainsMono Nerd Font + Inter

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

> Note: local secrets, caches, and machine-specific state should not be committed.

---

## 📥 Installation (Arch Linux)

> ⚠️ This setup targets **Wayland/Sway**. Make sure your GPU drivers and firmware are correctly installed first.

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

#### Core Sway / Wayland desktop

```bash
sudo pacman -S --needed \
  sway swaybg swayidle swaylock-effects waybar swaync \
  wofi waypaper wl-clipboard wl-clip-persist \
  grim slurp satty \
  xdg-desktop-portal xdg-desktop-portal-wlr xdg-desktop-portal-gtk \
  xorg-xwayland qt5-wayland qt6-wayland polkit-gnome \
  kanshi brightnessctl playerctl libnotify xdg-user-dirs
```

#### Audio (PipeWire)

```bash
sudo pacman -S --needed \
  pipewire pipewire-alsa pipewire-pulse pipewire-jack wireplumber \
  pavucontrol
```

#### Network / Bluetooth / storage

```bash
sudo pacman -S --needed \
  iwd iwgtk impala \
  bluez bluez-utils blueman \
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
  mpv mpd mpc ncmpcpp \
  zathura zathura-pdf-mupdf imv \
  qalculate-gtk gsimplecal \
  bitwarden steam zed octopi
```

#### Fonts / themes / icons / cursor

```bash
sudo pacman -S --needed \
  ttf-jetbrains-mono-nerd inter-font noto-fonts noto-fonts-emoji \
  papirus-icon-theme
```

#### AUR / optional (install what you actually use)

```bash
paru -S --needed \
  tela-circle-icon-theme bibata-cursor-theme whitesur-gtk-theme \
  wofi-emoji wofi-bluetooth \
  brave-bin onlyoffice-bin topgrade \
  pnpm
```

**Notes:**
- Install **Brave / OnlyOffice / Zed** from pacman or AUR depending on the package name available on your system (do not install duplicates).
- `bitwarden` is the official GUI client (chosen instead of `pass`/`wofi-pass`/`rbw`).
- `swaylock-effects` is required because the swaylock config uses blur/vignette/clock/indicator options.
- `pinentry-gnome3` is the configured pinentry program for GPG; install the package that provides it on your Arch setup.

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

# Optional services
systemctl --user enable --now mpd
sudo systemctl enable --now bluetooth iwd
```

### Wallpapers / themes / cursors

- Download Gruvbox wallpapers from: <https://gruvbox-wallpapers.pages.dev/>
- Place wallpapers in: `/usr/share/backgrounds/` (or update your Waypaper/swaylock paths)
- The current swaylock config expects: `/usr/share/backgrounds/Gruvbox/Mandalorian.jpg`
- Apply/install the GTK/icon/cursor themes referenced by Sway:
  - `WhiteSur-Dark`
  - `Tela-circle-purple` / `Tela-circle-dark`
  - `Bibata-Modern-Ice` / `Bibata-Modern-Ice-Right`
  - `Papirus-Dark` (Waybar tray icon theme)

Most themes/icons/cursors can be installed from pacman or AUR.

### GPG / SSH (manual import required)

> **Important:** You must manually import your **SSH keys** and **GPG keys** on a new machine.

- GPG agent config is tracked (`~/.gnupg/gpg-agent.conf`) and uses `pinentry-gnome3`.
- After importing keys, verify:

```bash
gpg --list-keys
gpg --list-secret-keys
ssh-add -l   # when using gpg-agent SSH support
```

- Make sure the pinentry program exists:

```bash
which pinentry-gnome3
```

### Waybar / SwayNC / Waypaper / Kanshi

- Waybar config: `~/.config/waybar/config.jsonc` + `~/.config/waybar/style.css`
- SwayNC config: `~/.config/swaync/config.json` + `~/.config/swaync/style.css`
- Waypaper restores the last wallpaper with `waypaper --restore` (started by Sway)
- Kanshi config: `~/.config/kanshi/config` (auto-applies display profiles)

Check outputs for Kanshi profiles:

```bash
swaymsg -t get_outputs
```

Then adjust `~/.config/kanshi/config` to match your monitor names/modes.

### Bitwarden

- Use the official **Bitwarden desktop app** for vault/password management.
- `Super + p` launches `bitwarden-desktop` in the Sway config.

---

## 🧠 Helix Language Servers / Formatters

Install the tools used by `~/.config/helix/languages.toml` to avoid broken editor features.

| Language / Feature | Tool(s) | Notes |
|---|---|---|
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

## 💡 Workflow & Keybinds

- **Super + Enter** → Terminal (Alacritty)
- **Super + Space** → Wofi launcher
- **Super + X** → Power menu
- **Super + p** → Bitwarden desktop
- **Super + Shift + w** → Waypaper
- **Super + n** → SwayNC notification center toggle
- **Print** → Screenshot (full screen)
- **Shift + Print** → Screenshot (region → Satty)
- **Super + Shift + b** → Wofi Bluetooth
- **Super + Shift + n** → iwgtk (Wi-Fi)

See `~/.config/sway/config` for the full keymap.

---

## 🛠️ Local Scripts

Tracked scripts in `~/.local/bin/`:

- `wofi-power-menu-local` — Wofi power menu for Sway
- `wofi-pass` — legacy pass/wofi script (kept, but not used by default now that Bitwarden GUI is preferred)
- `taskadd` — Taskwarrior helper
- `git-pretty-status` — git status helper
- `songinfo` — now-playing helper

Some keybinds reference external helpers (for example `wofi-emoji`, `wofi-bluetooth`, `waypaper`) that should be installed as packages.

---

## ⚠️ Known Manual / Machine-Specific Notes

- This config contains some hardcoded `/home/penzulo/...` paths (e.g. Sway scripts, Git alias). Update them for a different username.
- `~/.config/sway/config` starts `kanshi`, `swaync`, and `waypaper --restore`.
- If you use a display manager, configure it separately (not included in this repo).
- Docker is installed in the package list, but enabling/using it may require extra group/daemon setup depending on your preference.

---

## 📝 License

MIT — feel free to reuse or adapt.
