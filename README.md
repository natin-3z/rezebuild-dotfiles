<div align="center">

# rezebuild-dotfiles

**`v2.0 — Liquid State` · Portable GNU Stow dotfiles for Hyprland (Lua) + Global & Hybrid Liquid Glass + Multilingual Dynamic Island (`pt-BR` / `EN` / `RU`) + Glassy Noctalia**

![Release](https://img.shields.io/badge/Release-v2.0%20%E2%80%94%20Liquid%20State-0A84FF?style=for-the-badge)
![Distro](https://img.shields.io/badge/Distro-CachyOS%20%2F%20Arch-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-0.57.2-58E1FF?style=for-the-badge)
![Noctalia](https://img.shields.io/badge/Noctalia-5.8.0-8B5CF6?style=for-the-badge)
![Quickshell](https://img.shields.io/badge/Quickshell-0.3.2-41CD52?style=for-the-badge&logo=qt&logoColor=white)
![GNU Stow](https://img.shields.io/badge/Managed%20with-GNU%20Stow-2E3440?style=for-the-badge)

**English** · [Português (BR)](README.pt-BR.md)

</div>

---

## Screenshots

<p align="center">
  <img src="screenshots/en/desktop.png" alt="Desktop overview with glassy Noctalia capsules and Dynamic Island" width="100%" />
</p>

| Dynamic Island (`Super + N`) | Settings (`Super + I`) |
| :---: | :---: |
| ![Dynamic Island](screenshots/en/island.png) | ![Settings window](screenshots/en/settings.png) |

| Noctalia Launcher (`Super + Space`) | Lock Screen (`Super + L`) |
| :---: | :---: |
| ![Launcher](screenshots/en/launcher.png) | ![Lock Screen](screenshots/en/lock.png) |

> **Multilingual UI:** The Dynamic Island and Settings window switch live between **English (`en`)**, **Brazilian Portuguese (`pt-BR`)**, and **Russian (`ru`)** in `Super + I` → **Appearance**, or during installation via `./install.sh` (`--lang` or interactive prompt).

---

## Highlights

- **Global Window & Hybrid Shell Liquid Glass:**
  - Full-pane window refraction across regular apps via `active_opacity = 0.95` / `inactive_opacity = 0.85` ([`decorations.lua`](hypr/.config/hypr/config/decorations.lua)) and calibrated optics (`clarity = 0.52`, `magnify = 0.035`, `bevel = 44`, `saturation = 1.22`) in [`hyprland.lua`](hypr/.config/hypr/hyprland.lua).
  - Easy per-app opt-out in [`windowrules.lua`](hypr/.config/hypr/config/windowrules.lua) via `hl.window_rule({ match = { class = "^(my-app)$" }, opacity = "1.0 override" })`; on integrated GPUs, lower `decoration.blur.passes` from `4` to `2`–`3`.
  - `shell-generated.lua` (the sliders under `Super + I` → *Windows*) intentionally stays disconnected in `v2.0` so it never overwrites the global window glass configuration.
  - The Dynamic Island (`quickshell-glass-*`) runs in `hypr-liquid-glass` **Exact mode**, while Noctalia's capsules and panels (`noctalia-*`) receive live alpha refraction (`drawLayerGlass`, tuned with `layer_blur = 0.22` and `layer_saturation = 1.22`) simultaneously via [`patches/hypr-liquid-glass-hybrid.patch`](patches/hypr-liquid-glass-hybrid.patch).
- **Isolated & Multilingual Dynamic Island (`auto`, `pt-BR`, `EN`, `RU`):**
  - Collapsed top-center pill with 24-hour date/clock and album-tinted MPRIS equalizer (`LyrxStore` stubbed out to keep logs clean with zero polling warnings).
  - Expanded center panel (`Super + N`): album-colored MPRIS media player, drag-and-drop **Shelf** (files, images, links, text), **Timer** (`1 m` – `1 h`), expandable monthly calendar, and notification history with screen-wide ripple waves.
- **Bi-Directional Light ↔ Dark Sync & Live Glass Settings (`Super + I` / `Super + Z`):**
  - Switching **Dark / Light** in either Quickshell (`Super + I` → **Appearance**) or Noctalia (`Super + Z` / Control Center) synchronizes both shells, capsule fills (`surface_container`), and GTK/Qt templates automatically.
  - [`SettingsApp.qml`](quickshell/.config/quickshell/SettingsApp.qml) disables static wallpaper backdrops when `hypr-liquid-glass` is active so the window refracts whatever is genuinely behind it, while [`Wall.qml`](quickshell/.config/quickshell/Wall.qml) still reads Noctalia's wallpaper (`~/.local/state/noctalia/settings.toml`) for preview cards.
  - Noctalia's Settings window (`Super + Z`) combines native `settings_window_translucent = true` with a language-independent class rule (`0.82 / 0.76`) for clear glass in both themes.
- **Lean, Glassy Noctalia Without Redundancies:**
  - Floating capsule bar (`background_opacity = 0.0`, `capsule = true`, `capsule_opacity = 0.28`, `center = []`, `dead_zone.click_through = true`) and shadow-free panels (`shadow = false`, `popup_shadows = false`) leaving crisp edges for the shader.
  - Redundant clock widget, media bar widget, and track-change media OSD (`osd.kinds.media = false`) disabled while keeping volume/brightness OSDs active.
  - Noctalia's notification daemon disabled (`notification.enable_daemon = false`) and its Control Center Notifications tab hidden (`control_center.hidden_tabs = [ "notifications" ]`), handing `org.freedesktop.Notifications` exclusively to Quickshell.
- **Fullscreen Game-Friendly:**
  - Opaque fullscreen windows hide the top-layer island, block notification waves, and pause extra shader effects automatically.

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
- **Distros:** `install.sh` and the pacman rebuild hook target **Arch Linux / CachyOS**. On other distributions with Hyprland `0.57+` (Lua), Quickshell `0.3+`, and Noctalia `5.8+`, stow the config packages and build `~/src/hypr-liquid-glass` manually.
- **NVIDIA:** GPU environment variables (`GBM_BACKEND`, `__GLX_VENDOR_LIBRARY_NAME`, `LIBVA_DRIVER_NAME`, `__GL_GSYNC_ALLOWED`) are commented out by default in [`hypr/.config/hypr/config/environment.lua`](hypr/.config/hypr/config/environment.lua) — uncomment what matches your hardware.
- **Keyboard layout:** Review `kb_layout` and `kb_variant` in [`hypr/.config/hypr/config/inputs.lua`](hypr/.config/hypr/config/inputs.lua) (default is `us` / `intl`).

---

## GNU Stow Repository Structure

```text
~/dotfiles/
├── hypr/.config/hypr/              # Hyprland Lua config (hyprland.lua, config/*.lua, shell-settings.json, xdph.conf)
├── quickshell/.config/quickshell/  # Isolated Dynamic Island + pt-BR/EN/RU translations + glass shaders
├── noctalia/.config/noctalia/      # Glassy capsule bar + disabled notification daemon/tab & media OSD
├── kitty/.config/kitty/            # Translucent Kitty config + Noctalia color theme
├── fish/.config/fish/              # Clean portable Fish config (Arch & CachyOS friendly)
├── local-bin/.local/bin/           # rebuild-hypr-liquid-glass helper script
├── patches/                        # Hybrid liquid-glass patch + BASE_COMMIT.txt
├── hooks/                          # Pacman hook template (90-rebuild-hypr-liquid-glass.hook.in)
├── screenshots/                    # Localized screenshot galleries (en/ and pt-BR/)
├── DEPENDENCIES.md                 # Curated package list (official & AUR)
├── install.sh                      # Safe installer with backups, --dry-run, and language selector
├── README.md                       # English documentation
└── README.pt-BR.md                 # Brazilian Portuguese documentation
```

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
./install.sh --stow          # Moves conflicting files to ~/.local/state/dotfiles-backup-<ts>/ and runs GNU Stow
./install.sh --lang en       # Updates only the persisted language in shell-settings.json
./install.sh --build-plugin  # Clones hypr-liquid-glass at BASE_COMMIT, applies the hybrid patch, and builds .so
./install.sh --install-hook  # Renders and installs /etc/pacman.d/hooks/90-rebuild-hypr-liquid-glass.hook via sudo
```

### 5. Log out and log back in to Hyprland
`hyprland.lua` loads `~/src/hypr-liquid-glass/liquid-glass.so` automatically, and `autostart.lua` starts `env QS_LAYER_GLASS=1 qs` before `noctalia` so Quickshell cleanly claims `org.freedesktop.Notifications`.

---

## Monitor Configuration

The repository ships with a portable auto-detect layout (`preferred` / `auto`) so it works out of the box on any display setup.

1. List your connected outputs:
   ```sh
   hyprctl monitors
   ```
2. **Hyprland layout:** Edit [`hypr/.config/hypr/config/monitors.lua`](hypr/.config/hypr/config/monitors.lua) using [`hypr/.config/hypr/config/monitors.lua.example`](hypr/.config/hypr/config/monitors.lua.example) as a reference, and optionally set `MONITOR1` / `MONITOR2` in [`hypr/.config/hypr/config/variables.lua`](hypr/.config/hypr/config/variables.lua) to pin workspaces per monitor.
3. **Dynamic Island output (multi-monitor):** By default the island opens on Qt's first screen (`Quickshell.screens[0]`). To pin it to a specific output (e.g. `DP-1`), pass `QS_MONITOR` in [`hypr/.config/hypr/config/autostart.lua`](hypr/.config/hypr/config/autostart.lua):
   ```lua
   hl.exec_cmd("env QS_LAYER_GLASS=1 QS_MONITOR=DP-1 qs")
   ```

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

### Dynamic Island & Noctalia
| Shortcut | Action |
|---|---|
| `Super + N` | Toggle Dynamic Island center panel (Media, Shelf, Timer, Calendar, Notifications) |
| `Super + I` | Toggle Dynamic Island & Glass Settings (`EN` / `pt-BR` / `RU`) |
| `Super + Space` | Noctalia application launcher |
| `Super + .` | Noctalia emoji picker (`launcher /emo`) |
| `Super + X` | Noctalia Control Center |
| `Super + Z` | Noctalia Settings |
| `Super + Tab` | Noctalia window switcher |
| `Super + V` | Noctalia clipboard history |
| `Super + Shift + W` | Noctalia wallpaper picker |
| `Super + A` | Noctalia Control Center notifications shortcut *(tab hidden by default)* |
| `Super + L` | Lock session (Noctalia) |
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
| `Super + Shift + S` | Region screenshot (Noctalia) |
| `Super + Ctrl + Shift + S` | Fullscreen screenshot (Noctalia) |
| `Super + P` | Color picker (`hyprpicker -a -n`) |

### Windows, Workspaces & Hardware
| Shortcut | Action |
|---|---|
| `Super + Q` / `Super + Escape` | Close active window / force-kill target (`hyprctl kill`) |
| `Super + F` / `Super + D` | True fullscreen / maximized fullscreen (`mode = 1`) |
| `Super + Alt + Space` / `Super + J` | Toggle float-tile / toggle split |
| `Super + Arrows` / `Alt + Tab` | Move focus / cycle next window |
| `Super + Shift + Arrows` | Move window directionally |
| `Super + LMB` / `Super + RMB` | Drag / resize window |
| `Super + 1…4` / `Super + Ctrl + 1…4` | Focus workspace (absolute / monitor-relative) |
| `Super + Ctrl + Left / Right / Down` | Previous / next / empty workspace on monitor |
| `Super + Ctrl + Shift + 1…4` *(or `Left` / `Right`)* | Move window to workspace (`Super + Shift + Alt + 1…4` without following) |
| `Super + Scroll` / `Super + Shift + Scroll` | Switch workspace / move window across monitors |
| `Super + S` | Toggle special workspace (scratchpad) |
| `XF86Audio*` / `XF86MonBrightness*` | Volume, mute, mic mute, media playback, and brightness *(works while locked)* |

> **Tip:** To bind a dedicated shortcut for parking the active window onto the Dynamic Island Shelf, add:
> ```lua
> hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("qs ipc call shelf stashWindow"))
> ```

---

## Patch Notes (`v2.0 — Liquid State`)

- Calibrated full-pane `liquid_glass` window and layer optics (`clarity = 0.52`, `magnify = 0.035`, `bevel = 44`, `layer_blur = 0.22`, `saturation = 1.22`) in `hyprland.lua` (`shell-generated.lua` kept disconnected by design).
- Added bi-directional Light ↔ Dark theme sync between Quickshell (`AppearancePage.qml`) and Noctalia (`hooks.theme_mode_changed`), unified capsule fills to `surface_container`, and tuned Light-mode secondary text contrast (`Theme.qml`, `GlassCard.qml`).
- Removed static wallpaper overlay inside `SettingsApp.qml` when `hypr-liquid-glass` is active and enabled translucent glass on Noctalia Settings (`settings_window_translucent = true` + language-independent class rule `0.82 / 0.76`).
- Fixed `swash` screenshot annotator in comma-decimal locales & Light mode (`env LC_NUMERIC=C` on Noctalia's `swash` commands + `opacity = "1.0 override"` in `windowrules.lua`; run `pkill -x swash` once if an older `dev.lemmy.swash` background D-Bus instance is still active).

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
