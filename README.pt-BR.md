<div align="center">

# rezebuild-dotfiles

**`v2.1 — Liquid State` · Dotfiles portáveis (GNU Stow) para Hyprland (Lua) + Liquid Glass Global e Híbrido + Dynamic Island Multilíngue (`pt-BR` / `EN` / `RU`) + Noctalia Glassy**

![Release](https://img.shields.io/badge/Release-v2.1%20%E2%80%94%20Liquid%20State-0A84FF?style=for-the-badge)
![Distro](https://img.shields.io/badge/Distro-CachyOS%20%2F%20Arch-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-0.57.2-58E1FF?style=for-the-badge)
![Noctalia](https://img.shields.io/badge/Noctalia-5.8.0-8B5CF6?style=for-the-badge)
![Quickshell](https://img.shields.io/badge/Quickshell-0.3.2-41CD52?style=for-the-badge&logo=qt&logoColor=white)
![GNU Stow](https://img.shields.io/badge/Gerenciado%20com-GNU%20Stow-2E3440?style=for-the-badge)

[English](README.md) · **Português (BR)**

</div>

---

## Evolução Visual e Temas (`v1.0` → `v2.1`)

| `v1.0` — Interface padrão do Hyprland no CachyOS (Sem Refração) | `v2.1` — Modo Claro | `v2.1` — Modo Escuro |
| :---: | :---: | :---: |
| ![v1.0 Interface padrão do Hyprland no CachyOS](screenshots/first_ver/before-noctalia-shell.png) | ![v2.1 Modo Claro](screenshots/pt-BR/whitemode.png) | ![v2.1 Modo Escuro](screenshots/pt-BR/darkmode.png) |

Da interface padrão opaca da `v1.0` para o `v2.1 — Liquid State`, o desktop ganha refração GLESv2 em tempo real nas janelas e camadas, com sincronia bidirecional Claro ↔ Escuro entre o Quickshell (`Super + I`), o Noctalia (`Super + Z`) e os templates GTK/Qt.

<details>
<summary>Mais capturas da v1.0 (Desktop e Configurações do Noctalia)</summary>

| `v1.0` — Desktop | `v1.0` — Configurações do Noctalia (`Super + Z`) |
| :---: | :---: |
| ![v1.0 Desktop](screenshots/first_ver/before-desktop.png) | ![v1.0 Configurações do Noctalia](screenshots/first_ver/before-noctalia-settings.png) |

</details>

---

## Screenshots (`v2.1 — Liquid State`)

<p align="center">
  <img src="screenshots/pt-BR/heroshoot.png" alt="Visão geral do desktop v2.1 Liquid State com cápsulas glassy do Noctalia e Dynamic Island" width="100%" />
</p>

| Dynamic Island (`Super + N`) | Configurações (`Super + I`) |
| :---: | :---: |
| ![Dynamic Island](screenshots/pt-BR/island.png) | ![Janela de configurações](screenshots/pt-BR/settings.png) |

| Lançador do Noctalia (`Super + Space`) | Tela de bloqueio (`Super + L`) |
| :---: | :---: |
| ![Lançador](screenshots/pt-BR/launcher.png) | ![Tela de bloqueio](screenshots/pt-BR/lock.png) |

<p align="center">
  <img src="screenshots/pt-BR/tile.png" alt="Janelas em tiling exibindo refração global do hypr-liquid-glass" width="100%" />
</p>
<p align="center"><em>Fluxo com janelas em tiling e refração global ao vivo do <code>hypr-liquid-glass</code> entre camadas e aplicativos.</em></p>

> **Interface multilíngue:** a Dynamic Island e a janela de Configurações alternam ao vivo entre **Português do Brasil (`pt-BR`)**, **Inglês (`en`)** e **Russo (`ru`)** em `Super + I` → **Aparência**, ou já na instalação via `./install.sh` (`--lang` ou menu interativo).

---

## Destaques

- **Liquid Glass global e híbrido:** refração GLESv2 em tempo real em janelas comuns, cápsulas/painéis do Noctalia e camadas em modo Exact do Quickshell via [`patches/hypr-liquid-glass-hybrid.patch`](patches/hypr-liquid-glass-hybrid.patch), com opt-out simples por aplicativo em [`windowrules.lua`](hypr/.config/hypr/config/windowrules.lua).
- **Dynamic Island isolada e multilíngue (`auto`, `pt-BR`, `EN`, `RU`):** pílula no topo central com relógio 24h e equalizador MPRIS que expande (`Super + N`) em controles de mídia, Prateleira arrastar-e-soltar, Timer, Calendário e ondas de notificação — com auto-recuperação ao religar o monitor.
- **Sincronia bidirecional Claro ↔ Escuro:** alternar entre Escuro e Claro no Quickshell (`Super + I`) ou no Noctalia (`Super + Z` / Central de Controle) mantém ambas as shells, as cápsulas, as janelas translúcidas de configurações e os templates GTK/Qt sincronizados automaticamente.
- **Noctalia enxuto, glassy e sem redundâncias:** barra em cápsulas translúcidas flutuantes com centro *click-through*; relógio duplicado, widget de mídia na barra, OSD de troca de faixa e daemon/aba de notificações do Noctalia ficam desativados para o Quickshell assumir `org.freedesktop.Notifications` sem disputa.
- **Amigável a jogos em tela cheia:** em fullscreen opaco, a ilha na camada superior é ocultada, ondas de notificação são bloqueadas e efeitos extras pausam automaticamente.

---

## Pré-requisitos, versões testadas e compatibilidade

Testado em **CachyOS / Arch Linux**:

| Componente | Versão testada |
|---|---|
| Hyprland (config Lua) | `0.57.2` |
| Noctalia | `5.8.0` |
| Quickshell | `0.3.2` |
| GCC (`-std=c++26`) | `16.2.1` |
| Commit base do `hypr-liquid-glass` | `c60041b678636bfaf945cf100899b45e65246e34` ([`patches/BASE_COMMIT.txt`](patches/BASE_COMMIT.txt)) |

Veja a lista curada de pacotes oficiais e AUR em [`DEPENDENCIES.md`](DEPENDENCIES.md).

### Notas de compatibilidade
- **Distros:** o `install.sh` e o pacman hook foram feitos para **Arch Linux / CachyOS**. Em outras distros com Hyprland `0.57+` (Lua), Quickshell `0.3+` e Noctalia `5.8+`, aplique os pacotes com GNU Stow (`--no-folding`), copie os arquivos de `templates/` e compile `~/src/hypr-liquid-glass` manualmente.
- **NVIDIA:** as variáveis de ambiente para GPU NVIDIA (`GBM_BACKEND`, `__GLX_VENDOR_LIBRARY_NAME`, `LIBVA_DRIVER_NAME`, `__GL_GSYNC_ALLOWED`) vêm comentadas por padrão em [`hypr/.config/hypr/config/environment.lua`](hypr/.config/hypr/config/environment.lua) — descomente conforme o seu hardware.
- **Layout de teclado e UWSM:** revise `kb_layout` e `kb_variant` em [`hypr/.config/hypr/config/inputs.lua`](hypr/.config/hypr/config/inputs.lua) (padrão `us` / `intl`). O prefixo de sessão UWSM é autodetectado em [`binds.lua`](hypr/.config/hypr/config/binds.lua).

<details>
<summary>Estrutura GNU Stow do repositório</summary>

```text
~/dotfiles/
├── hypr/.config/hypr/              # Config Lua do Hyprland (hyprland.lua, config/*.lua, xdph.conf)
├── quickshell/.config/quickshell/  # Dynamic Island isolada + traduções pt-BR/EN/RU + shaders de vidro
├── noctalia/.config/noctalia/      # Barra em cápsulas glassy + daemon/aba de notificações e OSD de mídia desativados
├── kitty/.config/kitty/            # Config visual translúcida do Kitty (inclui tema dinâmico do Noctalia)
├── fish/.config/fish/              # Config portável do Fish (compatível com Arch e CachyOS)
├── local-bin/.local/bin/           # Script auxiliar rebuild-hypr-liquid-glass
├── templates/                      # Templates de arquivos mutáveis em runtime (shell-settings.json, kitty-noctalia.conf)
├── patches/                        # Patch híbrido do liquid-glass + BASE_COMMIT.txt
├── hooks/                          # Template de pacman hook (90-rebuild-hypr-liquid-glass.hook.in)
├── screenshots/                    # Galerias visuais (first_ver/, en/ e pt-BR/)
├── DEPENDENCIES.md                 # Lista curada de pacotes (oficiais e AUR)
├── THIRD-PARTY.md                  # Atribuições completas e textos integrais das licenças MIT de terceiros
├── install.sh                      # Instalador seguro (Stow --no-folding, backups, templates e --lang)
├── README.md                       # Documentação em inglês
└── README.pt-BR.md                 # Documentação em português do Brasil
```

</details>

---

## Instalação passo a passo

### 1. Instale as dependências
Siga o comando correspondente a CachyOS ou Arch Linux em [`DEPENDENCIES.md`](DEPENDENCIES.md).

### 2. Clone o repositório
```sh
git clone https://github.com/natin-3z/rezebuild-dotfiles.git ~/dotfiles
cd ~/dotfiles
```

### 3. Simule primeiro (recomendado)
```sh
./install.sh --dry-run --all
```

### 4. Aplique os dotfiles, compile o plugin e instale o pacman hook
Instalação interativa (exibe o menu de escolha do idioma da Dynamic Island — `auto`, `en`, `pt-BR` ou `ru`):
```sh
./install.sh --all
```

Instalação não-interativa definindo o idioma direto pela flag:
```sh
./install.sh --all --lang pt-BR
# ou
./install.sh --all --lang en
```

Ou execute por etapas:
```sh
./install.sh --stow          # Move conflitos para ~/.local/state/dotfiles-backup-<ts>/, aplica stow --no-folding e inicializa templates/
./install.sh --lang pt-BR    # Atualiza apenas o idioma persistido em ~/.config/hypr/shell-settings.json
./install.sh --build-plugin  # Clona hypr-liquid-glass no BASE_COMMIT, aplica o patch híbrido e compila o .so
./install.sh --install-hook  # Renderiza e instala /etc/pacman.d/hooks/90-rebuild-hypr-liquid-glass.hook via sudo
```

### 5. Faça logout e login no Hyprland
O `hyprland.lua` carrega `~/src/hypr-liquid-glass/liquid-glass.so` automaticamente e o `autostart.lua` inicia `env QS_LAYER_GLASS=1 qs` antes do `noctalia` para o Quickshell assumir `org.freedesktop.Notifications` sem disputa.

---

## Configuração de monitores

O repositório vem com detecção automática (`preferred` / `auto`) em [`monitors.lua`](hypr/.config/hypr/config/monitors.lua) para funcionar de imediato em qualquer monitor.

1. Descubra os nomes reais das suas saídas com:
   ```sh
   hyprctl monitors
   ```
2. **Overrides locais da máquina (sem sujar o Git):** crie `~/.config/hypr/config/local.lua` (ignorado pelo Git e carregado via `pcall(require, "config.local")` em [`hyprland.lua`](hypr/.config/hypr/hyprland.lua)) usando [`hypr/.config/hypr/config/monitors.lua.example`](hypr/.config/hypr/config/monitors.lua.example) como referência:
   - Defina `MONITOR1` / `MONITOR2` / `PRIMARY_MONITOR` para vincular workspaces por saída.
   - Defina `LOCAL_MONITORS = true` junto com suas regras `hl.monitor(...)` para pular o fallback genérico de `monitors.lua`.
   - Defina `QS_MONITOR = "DP-1"` (sua saída desejada) — o [`autostart.lua`](hypr/.config/hypr/config/autostart.lua) repassa a variável ao Quickshell automaticamente em vez de usar `Quickshell.screens[0]`.

---

## Recompilação após atualizações do Hyprland

Plugins C++ do Hyprland precisam ser compilados exatamente contra a ABI da versão instalada do Hyprland.

- Com o pacman hook instalado (`./install.sh --install-hook`), toda atualização de `hyprland`, `hyprland-git` ou `hyprland-cachyos` executa automaticamente:
  ```sh
  /usr/bin/runuser -u <seu-usuario> -- /home/<seu-usuario>/.local/bin/rebuild-hypr-liquid-glass
  ```
- Para recompilar manualmente quando quiser:
  ```sh
  ~/.local/bin/rebuild-hypr-liquid-glass
  ```
- **Importante:** o Hyprland só carrega o `liquid-glass.so` recém-compilado após **logout e login**. Se uma atualização maior do Hyprland alterar símbolos internos interceptados pelo plugin, confira o commit base em [`patches/BASE_COMMIT.txt`](patches/BASE_COMMIT.txt) e atualize `~/src/hypr-liquid-glass` a partir do upstream.

---

## Atalhos principais

Confirmados diretamente em [`hypr/.config/hypr/config/binds.lua`](hypr/.config/hypr/config/binds.lua):

| Atalho | Ação |
|---|---|
| `Super + N` | Abrir/fechar painel central da Dynamic Island (Mídia, Prateleira, Timer, Calendário, Notificações) |
| `Super + I` | Abrir/fechar configurações do vidro e da Dynamic Island (`pt-BR` / `EN` / `RU`) |
| `Super + Space` | Lançador de aplicativos do Noctalia |
| `Super + X` | Central de controle do Noctalia |
| `Super + Z` | Configurações do Noctalia |
| `Super + L` | Bloquear sessão (Noctalia) |
| `Super + Shift + S` | Captura de região (abre no editor `swash`) |
| `Super + V` | Histórico da área de transferência (Noctalia) |
| `Super + S` | Alternar workspace especial (scratchpad) |

<details>
<summary>Todos os atalhos (Aplicativos, Janelas, Workspaces, Mídia e Hardware)</summary>

### Extras do Noctalia
| Atalho | Ação |
|---|---|
| `Super + .` | Seletor de emojis do Noctalia (`launcher /emo`) |
| `Super + Tab` | Alternador de janelas do Noctalia |
| `Super + Shift + W` | Seletor de papel de parede (Noctalia) |
| `Super + Alt + C` | Menu de sessão / energia (Noctalia) |

### Aplicativos e utilitários
| Atalho | Ação |
|---|---|
| `Super + Return` | Terminal (`kitty`) |
| `Super + E` | Gerenciador de arquivos (`dolphin`) |
| `Super + W` | Navegador (`brave`) |
| `Super + T` | Editor de texto (`gnome-text-editor`) |
| `Super + C` / `XF86Calculator` | Calculadora (`gnome-calculator`) |
| `Ctrl + Shift + Escape` | Monitor do sistema (`kitty -e btop`) |
| `Super + Ctrl + Shift + S` | Captura de tela inteira (Noctalia) |
| `Super + P` | Seletor de cor (`hyprpicker -a -n`) |

### Janelas, workspaces, mouse e hardware
| Atalho | Ação |
|---|---|
| `Super + Q` / `Super + Escape` | Fechar janela ativa / encerrar alvo clicado (`hyprctl kill`) |
| `Super + F` / `Super + D` | Tela cheia real / tela cheia maximizada (`mode = 1`) |
| `Super + Alt + Space` / `Super + J` | Alternar janela flutuante / alternar divisão |
| `Super + Setas` / `Alt + Tab` | Mover foco / alternar próxima janela |
| `Super + Shift + Setas` | Mover janela na direção escolhida |
| `Super + Botão Esq.` / `Botão Dir.` | Arrastar / redimensionar janela com o mouse |
| `Super + 1…9` / `Super + Ctrl + 1…9` | Focar workspace (absoluto / relativo ao monitor) |
| `Super + Ctrl + Esq. / Dir. / Baixo` | Workspace anterior / próximo / vazio no monitor |
| `Super + Shift + 1…9` / `Super + Ctrl + Shift + 1…9` *(ou `Esq.` / `Dir.`)* | Mover janela para workspace (absoluto / relativo ao monitor; `Super + Shift + Alt + 1…9` sem seguir) |
| `Super + Scroll` / `Super + Shift + Scroll` | Trocar workspace / mover janela entre monitores |
| `XF86Audio*` / `XF86MonBrightness*` | Volume, mudo, microfone, mídia e brilho *(funcionam na tela bloqueada)* |

> **Dica:** para adicionar um atalho dedicado enviando a janela ativa para a Prateleira da Dynamic Island, adicione em `~/.config/hypr/config/local.lua` (ou `binds.lua`):
> ```lua
> hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd("qs ipc call shelf stashWindow"))
> ```

</details>

---

<details>
<summary>Patch Notes (<code>v2.1 — Liquid State</code>)</summary>

- **Calibração óptica e vidro global nas janelas:** parâmetros ópticos do `liquid_glass` (`clarity = 0.52`, `magnify = 0.035`, `bevel = 44`, `layer_blur = 0.22`, `saturation = 1.22`) em [`hyprland.lua`](hypr/.config/hypr/hyprland.lua) combinados com `active_opacity = 0.95` / `inactive_opacity = 0.85` e `blur.passes = 4` em [`decorations.lua`](hypr/.config/hypr/config/decorations.lua) *(em GPUs integradas, reduza `decoration.blur.passes` para `2`–`3`; adicione `hl.window_rule({ match = { class = "^(meu-app)$" }, opacity = "1.0 override" })` em `windowrules.lua` para opt-out por aplicativo)*.
- **`shell-generated.lua` desconectado por projeto:** os sliders da aba `Super + I` → *Janelas* permanecem intencionalmente desconectados na `v2.1` para nunca sobrescreverem a calibração global do vidro.
- **Sincronia Claro ↔ Escuro e Configurações em vidro:** sincronia bidirecional entre Quickshell (`AppearancePage.qml`) e Noctalia (`hooks.theme_mode_changed`), unificação das cápsulas em `surface_container`, ajuste de contraste dos textos secundários no modo Claro (`Theme.qml`, `GlassCard.qml`), remoção do papel de parede estático no fundo de `SettingsApp.qml` com `hypr-liquid-glass` ativo e vidro translúcido nas Configurações do Noctalia (`settings_window_translucent = true` + regra por classe `0.82 / 0.76`).
- **Auto-recuperação de monitor e limpeza do Quickshell:** `Gather` e `LiveIsland` envolvidos em `Variants` reativo (`shell.qml`) para recriar a Dynamic Island automaticamente após desconexão/reconexão DisplayPort/DPMS; remoção de 17 módulos/shaders não utilizados (`Bar`, `Osd`, `Launcher`, `PowerMenu`, `Sweep`, `dots.frag`, `sweep.frag`), correção dos comandos de `TestsPage.qml` (`noctalia msg screenshot-region` e `env QS_LAYER_GLASS=1 qs`) e alinhamento completo de `KeysPage.qml`, `ShelfView.qml`, `IslandPage.qml`, `WallpapersPage.qml` e `Tr.qml` (paridade 100% EN/pt-BR/RU).
- **Endurecimento do GNU Stow e overrides locais:** `install.sh` atualizado para `stow --no-folding`, `mkdir -p`, validação de `pkg-config` e `templates/` mutáveis (`shell-settings.json`, `kitty-noctalia.conf`); suporte a `~/.config/hypr/config/local.lua` (`LOCAL_MONITORS`, `QS_MONITOR`) e autodetecção de UWSM em `binds.lua`.
- **Correção do `swash` em locales com vírgula decimal e modo Claro:** prefixado `env LC_NUMERIC=C` nas chamadas do `swash` no Noctalia e `opacity = "1.0 override"` em `windowrules.lua` *(rode `pkill -x swash` uma vez caso exista instância antiga `dev.lemmy.swash` ativa em background no D-Bus)*.

</details>

---

## Próximos passos

- **Integração Dolphin / Qt6 / Kvantum:** seção futura documentando temas translúcidos Qt6/Dolphin sincronizados com a paleta dinâmica do Noctalia.

---

## Créditos e licenças

- **[Hyprland](https://hypr.land)** — compositor Wayland com configuração em Lua.
- **[Noctalia](https://noctalia.dev)** — desktop shell modular em cápsulas translúcidas e geração dinâmica de paletas.
- **[Quickshell](https://quickshell.org)** — toolkit QtQuick/Wayland usado na Dynamic Island.
- **[nevernight1337-dev/hypr-liquid-glass](https://github.com/nevernight1337-dev/hypr-liquid-glass)** — plugin GLESv2 de refração liquid glass para Hyprland (MIT).
- **[nevernight1337-dev/hypr-dots](https://github.com/nevernight1337-dev/hypr-dots)** — referência original da Dynamic Island em Quickshell, adaptada aqui em modo isolado e traduzida para `pt-BR` (MIT).
- **[bilalgursen/liquid-glass](https://github.com/bilalgursen/liquid-glass)** — shaders originais de liquid glass (MIT, veja [`quickshell/.config/quickshell/glass/LICENSE-liquid-glass`](quickshell/.config/quickshell/glass/LICENSE-liquid-glass)).

Para atribuições completas e textos integrais das licenças MIT de terceiros (incluindo `nevernight1337-dev`, Bilal Abdullah Gürşen e GlimmScope / Noman Ijaz), veja [`THIRD-PARTY.md`](THIRD-PARTY.md).
