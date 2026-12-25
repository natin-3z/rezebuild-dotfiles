# Dependências do Rice

Lista curada apenas com o que o setup realmente usa para rodar e compilar o plugin `hypr-liquid-glass` (sem dump de aplicativos pessoais ou jogos).

Versões testadas: **Hyprland 0.57.2** (config Lua), **Noctalia 5.8.0**, **Quickshell 0.3.2**, **GCC 16.2.1** em **CachyOS / Arch Linux**.

---

## 1. Repositórios oficiais (Arch Linux / CachyOS)

### Base gráfica e compositor
- `hyprland` (`0.57+`, com suporte a `hyprland.lua`)
- `xdg-desktop-portal-hyprland`
- `quickshell` (`0.3+`)
- `uwsm` *(opcional, recomendado para sessão `Hyprland (uwsm-managed)`)*

### Áudio, mídia e notificações
- `playerctl` (controle MPRIS para o player da Dynamic Island)
- `pipewire-audio` (`pw-play`, usado para o som do timer)
- `libnotify` (`notify-send`, usado pelos testes e alerta do timer)

### Captura de tela, cores, área de transferência e prateleira (Shelf)
- `grim`
- `slurp`
- `hyprpicker`
- `wl-clipboard`
- `xdg-utils` (`xdg-open`, usado pela Prateleira)
- `curl`
- `file`
- `python`

### Terminal, shell e gerenciamento dos dotfiles
- `kitty`
- `fish`
- `fastfetch` *(opcional, usado no `fish_greeting`)*
- `stow` (GNU Stow, para aplicar symlinks dos pacotes em `~/dotfiles`)

### Fontes, ícones e cursores
- `ttf-hack-nerd` *(recomendada pelo `Theme.qml` para os ícones da Dynamic Island)* ou outra Nerd Font (`ttf-meslo-nerd` / `ttf-fantasque-nerd`)
- `breeze-icons`
- `adwaita-cursors`
- `hyprcursor`

### Compilação do plugin `hypr-liquid-glass`
- `base-devel` (`gcc` 16+ com suporte a C++26, `make`, `pkgconf`)
- `git`
- `pixman`
- `libdrm`
- `hyprutils`
- `hyprlang`
- `aquamarine`
- `lua`
- `mesa` (`GLESv2`)

### Utilitários referenciados no config (opcionais / trocáveis em `config/variables.lua`)
- `dolphin` (gerenciador de arquivos padrão)
- `fcitx5` (método de entrada no `autostart.lua`)
- `awww` (wallpaper daemon opcional, usado apenas pela aba de papéis de parede do Quickshell)
- `zenity` *(opcional, seletor de pasta de papéis de parede no Quickshell)*

---

## 2. Repositórios CachyOS Extra / AUR

Alguns pacotes já existem pré-compilados nos repositórios do **CachyOS** (`cachyos-extra-v3` / `cachyos`), mas no **Arch puro** vêm do **AUR** (via `paru` ou `yay`):

- **Noctalia (`noctalia`):** disponível nos repos do CachyOS ou via AUR / release oficial ([noctalia.dev](https://noctalia.dev))
- **Swash (`swash`):** *(opcional)* anotador de capturas de tela configurado em `noctalia/.config/noctalia/config.toml` (`pipe_command`). Se não usar, ajuste `[shell.screenshot]` no `config.toml`
- **SF Pro (`apple-fonts` ou similar no AUR):** *(opcional)* fonte principal usada no `Theme.qml` da Dynamic Island; sem ela, o Qt faz fallback automático para a fonte sans padrão do sistema

---

## Comando rápido de instalação

### CachyOS (com repos CachyOS ativos)
```sh
sudo pacman -S --needed \
  hyprland xdg-desktop-portal-hyprland quickshell noctalia \
  playerctl pipewire-audio libnotify grim slurp hyprpicker wl-clipboard xdg-utils \
  curl file python kitty fish fastfetch stow \
  ttf-hack-nerd breeze-icons adwaita-cursors \
  base-devel git pixman libdrm hyprutils hyprlang aquamarine lua mesa
```

### Arch Linux puro
```sh
# 1. Oficiais
sudo pacman -S --needed \
  hyprland xdg-desktop-portal-hyprland quickshell \
  playerctl pipewire-audio libnotify grim slurp hyprpicker wl-clipboard xdg-utils \
  curl file python kitty fish fastfetch stow \
  ttf-hack-nerd breeze-icons adwaita-cursors \
  base-devel git pixman libdrm hyprutils hyprlang aquamarine lua mesa

# 2. AUR (ajuste conforme seu helper: paru ou yay)
paru -S --needed noctalia swash
```
