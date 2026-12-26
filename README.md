<div align="center">

# rezebuild-dotfiles

**`v2.1 — Liquid State` · Portable GNU Stow dotfiles for Hyprland (Lua) + Global & Hybrid Liquid Glass + Multilingual Dynamic Island (`pt-BR` / `EN` / `RU`) + Glassy Noctalia**

![Release](https://img.shields.io/badge/Release-v2.1%20%E2%80%94%20Liquid%20State-0A84FF?style=for-the-badge)
![Distro](https://img.shields.io/badge/Distro-CachyOS%20%2F%20Arch-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-0.57.2-58E1FF?style=for-the-badge)
![Noctalia](https://img.shields.io/badge/Noctalia-5.8.0-8B5CF6?style=for-the-badge)
![Quickshell](https://img.shields.io/badge/Quickshell-0.3.2-41CD52?style=for-the-badge&logo=qt&logoColor=white)
![GNU Stow](https://img.shields.io/badge/Managed%20with-GNU%20Stow-2E3440?style=for-the-badge)

**English** · [Português (BR)](README.pt-BR.md)

</div>

---

## Evolution & Theme Sync (`v1.0` → `v2.1`)

| `v1.0` — First Boot of CachyOS (No refraction) | `v2.1` — Light Mode | `v2.1` — Dark Mode |
| :---: | :---: | :---: |
| ![v1.0 First Boot of CachyOS](screenshots/first_ver/before-noctalia-shell.png) | ![v2.1 Light Mode](screenshots/en/whitemode.png) | ![v2.1 Dark Mode](screenshots/en/darkmode.png) |

From the default opaque `v1.0` shell to `v2.1 — Liquid State`, the desktop gains live GLESv2 refraction across windows and layers with bi-directional Light ↔ Dark theme sync between Quickshell (`Super + I`), Noctalia (`Super + Z`), and GTK/Qt templates.

<details>
<summary>More v1.0 legacy comparisons (Desktop & Noctalia Settings)</summary>

| `v1.0` — Desktop | `v1.0` — Noctalia Settings (`Super + Z`) |
| :---: | :---: |
| ![v1.0 Desktop](screenshots/first_ver/before-desktop.png) | ![v1.0 Noctalia Settings](screenshots/first_ver/before-noctalia-settings.png) |

</details>

---

## Screenshots (`v2.1 — Liquid State`)

<p align="center">
  <img src="screenshots/en/heroshoot.png" alt="v2.1 Liquid State desktop overview with glassy Noctalia capsules and Dynamic Island" width="100%" />
</p>

| Dynamic Island (`Super + N`) | Settings (`Super + I`) |
| :---: | :---: |
| ![Dynamic Island](screenshots/en/island.png) | ![Settings window](screenshots/en/settings.png) |

| Noctalia Launcher (`Super + Space`) | Lock Screen (`Super + L`) |
| :---: | :---: |
| ![Launcher](screenshots/en/launcher.png) | ![Lock Screen](screenshots/en/lock.png) |

<p align="center">
  <img src="screenshots/en/tile.png" alt="Tiled windows showcasing global hypr-liquid-glass refraction" width="100%" />
</p>
<p align="center"><em>Tiled window workflow with live global <code>hypr-liquid-glass</code> refraction across overlapping layers and apps.</em></p>

> **Multilingual UI:** The Dynamic Island and Settings window switch live between **English (`en`)**, **Brazilian Portuguese (`pt-BR`)**, and **Russian (`ru`)** in `Super + I` → **Appearance**, or during installation via `./install.sh` (`--lang` or interactive prompt).

---

## Highlights

- **Global & Hybrid Liquid Glass:** Real-time GLESv2 refraction across regular windows, Noctalia capsules/panels, and Quickshell Exact-mode layers via [`patches/hypr-liquid-glass-hybrid.patch`](patches/hypr-liquid-glass-hybrid.patch), with easy per-app opt-out in [`windowrules.lua`](hypr/.config/hypr/config/windowrules.lua).
- **Isolated & Multilingual Dynamic Island (`auto`, `pt-BR`, `EN`, `RU`):** Collapsed top-center pill with 24h clock and MPRIS equalizer that expands (`Super + N`) into media controls, drag-and-drop Shelf, Timer, Calendar, and notification waves, with automatic monitor-reconnect recovery.
- **Bi-Directional Light ↔ Dark Theme Sync:** Toggling Dark or Light mode in Quickshell (`Super + I`) or Noctalia (`Super + Z` / Control Center) keeps both shells, capsule fills, translucent settings windows, and GTK/Qt templates synchronized automatically.
- **Lean, Glassy Noctalia Without Redundancies:** Floating translucent capsules with a click-through center dead zone; duplicate clock, bar media widget, track-change OSD, and Noctalia's notification daemon/tab are disabled so Quickshell cleanly owns `org.freedesktop.Notifications`.
- **Fullscreen Game-Friendly:** Opaque fullscreen windows automatically hide the top-layer island, block notification waves, and pause extra shader work.

---

## Prerequisites, Tested Versions & Compatibility

Tested on **CachyOS / Arch Linux**:

| Component | Tested version |
|---|---|
| Hyprland (Lua config) | `0.57.2` |
| Noctalia | `5.8.0` |
| Quickshell | `0.3.2` |
| GCC (`-std=c++26`) | `16.2.1` |
| `hypr-liquid-glass` base commit | `c60041b678636bfaf945cf100899b45e65246e34` ([`patches/BASE_COMMIT.txt`](patches/BASE_COMMIT.txt)) |

See [`DEPENDENCIES.md`](DEPENDENCIES.md) for the curated list of official Arch/CachyOS and AUR packages.

### Compatibility Notes
- **Distros:** `install.sh` and the pacman rebuild hook target **Arch Linux / CachyOS**. On other distributions with Hyprland `0.57+` (Lua), Quickshell `0.3+`, and Noctalia `5.8+`, stow the config packages (`--no-folding`), seed `templates/`, and build `~/src/hypr-liquid-glass` manually.
- **NVIDIA:** GPU environment variables (`GBM_BACKEND`, `__GLX_VENDOR_LIBRARY_NAME`, `LIBVA_DRIVER_NAME`, `__GL_GSYNC_ALLOWED`) are commented out by default in [`hypr/.config/hypr/config/environment.lua`](hypr/.config/hypr/config/environment.lua) — uncomment what matches your hardware.
- **Keyboard layout & UWSM:** Review `kb_layout` and `kb_variant` in [`hypr/.config/hypr/config/inputs.lua`](hypr/.config/hypr/config/inputs.lua) (default is `us` / `intl`). UWSM session prefixes are auto-detected in [`binds.lua`](hypr/.config/hypr/config/binds.lua).

<details>
<summary>GNU Stow Repository Structure</summary>

```text
~/dotfiles/
├── hypr/.config/hypr/              # Hyprland Lua config (hyprland.lua, config/*.lua, xdph.conf)
├── quickshell/.config/quickshell/  # Isolated Dynamic Island + pt-BR/EN/RU translations + glass shaders
├── noctalia/.config/noctalia/      # Glassy capsule bar + disabled notification daemon/tab & media OSD
├── kitty/.config/kitty/            # Translucent Kitty config (includes Noctalia dynamic color theme)
├── fish/.config/fish/              # Clean portable Fish config (Arch & CachyOS friendly)
├── local-bin/.local/bin/           # rebuild-hypr-liquid-glass helper script
├── templates/                      # Runtime seed templates (shell-settings.json, kitty-noctalia.conf)
├── patches/                        # Hybrid liquid-glass patch + BASE_COMMIT.txt
├── hooks/                          # Pacman hook template (90-rebuild-hypr-liquid-glass.hook.in)
├── screenshots/                    # Visual galleries (first_ver/, en/, and pt-BR/)
├── DEPENDENCIES.md                 # Curated package list (official & AUR)
├── THIRD-PARTY.md                  # Full third-party attributions and MIT license notices
├── install.sh                      # Safe installer (--no-folding Stow, backups, templates, --lang)
├── README.md                       # English documentation
└── README.pt-BR.md                 # Brazilian Portuguese documentation
```

</details>

---

## Step-by-Step Installation

### 1. Install dependencies
Follow the Arch Linux or CachyOS command in [`DEPENDENCIES.md`](DEPENDENCIES.md).

### 2. Clone the repository
```sh
git clone https://github.com/natin-3z/rezebuild-dotfiles.git ~/dotfiles
cd ~/dotfiles
```

### 3. Dry-run first (recommended)
```sh
./install.sh --dry-run --all
```

### 4. Apply dotfiles, build the plugin, and install the pacman hook
Interactive install (asks which Dynamic Island language you want — `auto`, `en`, `pt-BR`, or `ru`):
```sh
./install.sh --all
```

Non-interactive install with an explicit language:
```sh
./install.sh --all --lang en
# or
./install.sh --all --lang pt-BR
```

Or run individual stages as needed:
```sh
./install.sh --stow          # Backs up conflicts to ~/.local/state/dotfiles-backup-<ts>/, runs stow --no-folding, and seeds templates/
./install.sh --lang en       # Updates only the persisted language in ~/.config/hypr/shell-settings.json
./install.sh --build-plugin  # Clones hypr-liquid-glass at BASE_COMMIT, applies the hybrid patch, and builds .so
./install.sh --install-hook  # Renders and installs /etc/pacman.d/hooks/90-rebuild-hypr-liquid-glass.hook via sudo
```

### 5. Log out and log back in to Hyprland
`hyprland.lua` loads `~/src/hypr-liquid-glass/liquid-glass.so` automatically, and `autostart.lua` starts `env QS_LAYER_GLASS=1 qs` before `noctalia` so Quickshell cleanly claims `org.freedesktop.Notifications`.

---

## Monitor Configuration

The repository ships with a portable auto-detect layout (`preferred` / `auto`) in [`monitors.lua`](hypr/.config/hypr/config/monitors.lua) so it works out of the box on any display setup.

1. List your connected outputs:
   ```sh
   hyprctl monitors
   ```
2. **Machine-local overrides (no Git conflicts):** Create `~/.config/hypr/config/local.lua` (ignored by Git and loaded via `pcall(require, "config.local")` in [`hyprland.lua`](hypr/.config/hypr/hyprland.lua)) using [`hypr/.config/hypr/config/monitors.lua.example`](hypr/.config/hypr/config/monitors.lua.example) as a reference:
   - Set `MONITOR1` / `MONITOR2` / `PRIMARY_MONITOR` to pin workspaces per output.
   - Set `LOCAL_MONITORS = true` alongside your `hl.monitor(...)` rules so the generic fallback in `monitors.lua` is skipped.
   - Set `QS_MONITOR = "DP-1"` (your desired output) — [`autostart.lua`](hypr/.config/hypr/config/autostart.lua) passes it to Quickshell automatically instead of defaulting to `Quickshell.screens[0]`.

---

## Rebuilding After Hyprland Updates

Hyprland C++ plugins must match the exact installed Hyprland ABI version.

- With the pacman hook installed (`./install.sh --install-hook`), upgrading `hyprland`, `hyprland-git`, or `hyprland-cachyos` automatically runs:
  ```sh
  /usr/bin/runuser -u <your-user> -- /home/<your-user>/.local/bin/rebuild-hypr-liquid-glass
  ```
- To rebuild manually at any time:
  ```sh
  ~/.local/bin/rebuild-hypr-liquid-glass
  ```
- **Important:** Hyprland only loads a newly compiled `liquid-glass.so` after you **log out and log back in**. If a major Hyprland release changes internal hooked symbols, check the base commit in [`patches/BASE_COMMIT.txt`](patches/BASE_COMMIT.txt) and update `~/src/hypr-liquid-glass` from upstream.

---

## Keybindings

Verified directly against [`hypr/.config/hypr/config/binds.lua`](hypr/.config/hypr/config/binds.lua):

| Shortcut | Action |
|---|---|
| `Super + N` | Toggle Dynamic Island center panel (Media, Shelf, Timer, Calendar, Notifications) |
| `Super + I` | Toggle Dynamic Island & Glass Settings (`EN` / `pt-BR` / `RU`) |
| `Super + Space` | Noctalia application launcher |
| `Super + X` | Noctalia Control Center |
| `Super + Z` | Noctalia Settings |
| `Super + L` | Lock session (Noctalia) |
| `Super + Shift + S` | Region screenshot (opens `swash` editor) |
| `Super + V` | Noctalia clipboard history |
| `Super + S` | Toggle special workspace (scratchpad) |

<details>
<summary>All keybindings (Apps, Windows, Workspaces, Media & Hardware)</summary>

### Noctalia Extras
| Shortcut | Action |
|---|---|
| `Super + .` | Noctalia emoji picker (`launcher /emo`) |
| `Super + Tab` | Noctalia window switcher |
| `Super + Shift + W` | Noctalia wallpaper picker |
| `Super + Alt + C` | Session / power menu (Noctalia) |

### Applications & Utilities
| Shortcut | Action |
|---|---|
| `Super + Return` | Terminal (`kitty`) |
| `Super + E` | File manager (`dolphin`) |
| `Super + W` | Browser (`brave`) |
| `Super + T` | Text editor (`gnome-text-editor`) |
| `Super + C` / `XF86Calculator` | Calculator (`gnome-calculator`) |
| `Ctrl + Shift + Escape` | System monitor (`kitty -e btop`) |
| `Super + Ctrl + Shift + S` | Fullscreen screenshot (Noctalia) |
| `Super + P` | Color picker (`hyprpicker -a -n`) |

### Windows, Workspaces, Mouse & Hardware
| Shortcut | Action |
|---|---|
| `Super + Q` / `Super + Escape` | Close active window / force-kill target (`hyprctl kill`) |
| `Super + F` / `Super + D` | True fullscreen / maximized fullscreen (`mode = 1`) |
| `Super + Alt + Space` / `Super + J` | Toggle floating window / toggle split |
| `Super + Arrows` / `Alt + Tab` | Move focus / cycle next window |
| `Super + Shift + Arrows` | Move window directionally |
| `Super + LMB` / `Super + RMB` | Drag / resize window |
| `Super + 1…9` / `Super + Ctrl + 1…9` | Focus workspace (absolute / monitor-relative) |
| `Super + Ctrl + Left / Right / Down` | Previous / next / empty workspace on monitor |
| `Super + Shift + 1…9` / `Super + Ctrl + Shift + 1…9` *(or `Left` / `Right`)* | Move window to workspace (absolute / monitor-relative; `Super + Shift + Alt + 1…9` without following) |
| `Super + Scroll` / `Super + Shift + Scroll` | Switch workspace / move window across monitors |
| `XF86Audio*` / `XF86MonBrightness*` | Volume, mute, mic mute, media playback, and brightness *(works while locked)* |

> **Tip:** To bind a dedicated shortcut for parking the active window onto the Dynamic Island Shelf, add to `~/.config/hypr/config/local.lua` (or `binds.lua`):
> ```lua
> hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd("qs ipc call shelf stashWindow"))
> ```

</details>

---

<details>
<summary>Patch Notes (<code>v2.1 — Liquid State</code>)</summary>

- **Optical calibration & global window glass:** Full-pane `liquid_glass` optics (`clarity = 0.52`, `magnify = 0.035`, `bevel = 44`, `layer_blur = 0.22`, `saturation = 1.22`) in [`hyprland.lua`](hypr/.config/hypr/hyprland.lua) paired with `active_opacity = 0.95` / `inactive_opacity = 0.85` and `blur.passes = 4` in [`decorations.lua`](hypr/.config/hypr/config/decorations.lua) *(on integrated GPUs, lower `decoration.blur.passes` to `2`–`3`; add `hl.window_rule({ match = { class = "^(my-app)$" }, opacity = "1.0 override" })` in `windowrules.lua` for per-app opt-out)*.
- **Disconnected `shell-generated.lua` by design:** The sliders under `Super + I` → *Windows* intentionally remain disconnected in `v2.1` so they never overwrite the calibrated global window glass configuration.
- **Bi-directional Light ↔ Dark sync & translucent Settings:** Synced Quickshell (`AppearancePage.qml`) and Noctalia (`hooks.theme_mode_changed`), unified capsule fills to `surface_container`, tuned Light-mode secondary text contrast (`Theme.qml`, `GlassCard.qml`), disabled static wallpaper backdrops in `SettingsApp.qml` when `hypr-liquid-glass` is active, and enabled translucent glass on Noctalia Settings (`settings_window_translucent = true` + language-independent class rule `0.82 / 0.76`).
- **Monitor auto-recovery & Quickshell cleanup:** Wrapped `Gather` and `LiveIsland` in a reactive `Variants` block (`shell.qml`) so the Dynamic Island automatically recreates after DisplayPort/DPMS disconnect/reconnect; removed 17 unused upstream modules/shaders (`Bar`, `Osd`, `Launcher`, `PowerMenu`, `Sweep`, `dots.frag`, `sweep.frag`), fixed `TestsPage.qml` commands (`noctalia msg screenshot-region` and `env QS_LAYER_GLASS=1 qs`), and aligned `KeysPage.qml`, `ShelfView.qml`, `IslandPage.qml`, `WallpapersPage.qml`, and `Tr.qml` (100% EN/pt-BR/RU parity).
- **GNU Stow hardening & local overrides:** Switched `install.sh` to `stow --no-folding` with base `mkdir -p`, `pkg-config` check, and runtime seed `templates/` (`shell-settings.json`, `kitty-noctalia.conf`); added optional gitignored `~/.config/hypr/config/local.lua` (`LOCAL_MONITORS`, `QS_MONITOR`) and UWSM auto-detection in `binds.lua`.
- **`swash` locale & Light-mode fix:** Prefixed Noctalia's `swash` commands with `env LC_NUMERIC=C` (fixes comma-decimal locales breaking GTK4 CSS alpha) and added `opacity = "1.0 override"` in `windowrules.lua` *(run `pkill -x swash` once if an older `dev.lemmy.swash` background D-Bus instance is still active)*.

</details>

---

## Roadmap

- **Dolphin / Qt6 / Kvantum integration:** upcoming section documenting translucent Qt6/Dolphin theming aligned with Noctalia's dynamic wallpaper palette.

---

## Credits & Licenses

- **[Hyprland](https://hypr.land)** — Wayland compositor with Lua configuration.
- **[Noctalia](https://noctalia.dev)** — Modular desktop shell, capsule bar, and dynamic palette engine.
- **[Quickshell](https://quickshell.org)** — QtQuick/Wayland shell toolkit powering the Dynamic Island.
- **[nevernight1337-dev/hypr-liquid-glass](https://github.com/nevernight1337-dev/hypr-liquid-glass)** — GLESv2 liquid glass compositor plugin for Hyprland (MIT).
- **[nevernight1337-dev/hypr-dots](https://github.com/nevernight1337-dev/hypr-dots)** — Original Quickshell Dynamic Island reference, adapted here in isolated mode with `pt-BR` localization (MIT).
- **[bilalgursen/liquid-glass](https://github.com/bilalgursen/liquid-glass)** — Original liquid glass shaders (MIT, see [`quickshell/.config/quickshell/glass/LICENSE-liquid-glass`](quickshell/.config/quickshell/glass/LICENSE-liquid-glass)).

For full third-party attribution and MIT license notices (including `nevernight1337-dev`, Bilal Abdullah Gürşen, and GlimmScope / Noman Ijaz), see [`THIRD-PARTY.md`](THIRD-PARTY.md).
