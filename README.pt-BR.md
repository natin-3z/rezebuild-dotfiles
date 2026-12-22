<div align="center">

# rezebuild-dotfiles

**`v2.0 — Liquid State` · Dotfiles portáveis (GNU Stow) para Hyprland (Lua) + Liquid Glass Global e Híbrido + Dynamic Island Multilíngue (`pt-BR` / `EN` / `RU`) + Noctalia Glassy**

![Release](https://img.shields.io/badge/Release-v2.0%20%E2%80%94%20Liquid%20State-0A84FF?style=for-the-badge)
![Distro](https://img.shields.io/badge/Distro-CachyOS%20%2F%20Arch-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-0.57.2-58E1FF?style=for-the-badge)
![Noctalia](https://img.shields.io/badge/Noctalia-5.8.0-8B5CF6?style=for-the-badge)
![Quickshell](https://img.shields.io/badge/Quickshell-0.3.2-41CD52?style=for-the-badge&logo=qt&logoColor=white)
![GNU Stow](https://img.shields.io/badge/Gerenciado%20com-GNU%20Stow-2E3440?style=for-the-badge)

[English](README.md) · **Português (BR)**

</div>

---

## Screenshots

<p align="center">
  <img src="screenshots/pt-BR/desktop.png" alt="Visão geral do desktop com cápsulas glassy do Noctalia e Dynamic Island" width="100%" />
</p>

| Dynamic Island (`Super + N`) | Configurações (`Super + I`) |
| :---: | :---: |
| ![Dynamic Island](screenshots/pt-BR/island.png) | ![Janela de configurações](screenshots/pt-BR/settings.png) |

| Lançador do Noctalia (`Super + Space`) | Tela de bloqueio (`Super + L`) |
| :---: | :---: |
| ![Lançador](screenshots/pt-BR/launcher.png) | ![Tela de bloqueio](screenshots/pt-BR/lock.png) |

> **Interface multilíngue:** a Dynamic Island e a janela de Configurações alternam ao vivo entre **Português do Brasil (`pt-BR`)**, **Inglês (`en`)** e **Russo (`ru`)** em `Super + I` → **Aparência**, ou já na instalação via `./install.sh` (`--lang` ou menu interativo).

---

## Destaques

- **Liquid glass global nas janelas + modo híbrido nas shells:**
  - Refração em toda a projeção das janelas comuns via `active_opacity = 0.95` / `inactive_opacity = 0.85` ([`decorations.lua`](hypr/.config/hypr/config/decorations.lua)) e calibração óptica (`clarity = 0.52`, `magnify = 0.035`, `bevel = 44`, `saturation = 1.22`) em [`hyprland.lua`](hypr/.config/hypr/hyprland.lua).
  - Opt-out simples por aplicativo em [`windowrules.lua`](hypr/.config/hypr/config/windowrules.lua) com `hl.window_rule({ match = { class = "^(meu-app)$" }, opacity = "1.0 override" })`; em GPUs integradas, reduza `decoration.blur.passes` de `4` para `2`–`3`.
  - O arquivo `shell-generated.lua` (sliders da aba `Super + I` → *Janelas*) permanece intencionalmente desconectado na `v2.0` para não sobrescrever o vidro global.
  - A Dynamic Island (`quickshell-glass-*`) usa o modo **Exact** do `hypr-liquid-glass`, enquanto cápsulas e painéis do Noctalia (`noctalia-*`) recebem refração por alfa (`drawLayerGlass` calibrado com `layer_blur = 0.22` e `layer_saturation = 1.22`) simultaneamente via [`patches/hypr-liquid-glass-hybrid.patch`](patches/hypr-liquid-glass-hybrid.patch).
- **Dynamic Island isolada e multilíngue (`auto`, `pt-BR`, `EN`, `RU`):**
  - Pílula recolhida no topo central com data/relógio 24h e equalizador MPRIS colorido pela capa do álbum (`LyrxStore` desativado para manter os logs limpos e sem warnings de polling).
  - Painel expandido (`Super + N`): player MPRIS com cor da capa, **Prateleira** (arrastar e soltar arquivos, imagens, links e textos), **Timer** (`1 m` a `1 h`), calendário mensal expansível e histórico de notificações com onda na tela.
- **Sincronia bidirecional Claro ↔ Escuro e menus em vidro real (`Super + I` / `Super + Z`):**
  - Alternar **Escuro / Claro** tanto no Quickshell (`Super + I` → **Aparência**) quanto no Noctalia (`Super + Z` / Central de Controle) sincroniza ambas as interfaces, as cápsulas (`surface_container`) e os templates GTK/Qt automaticamente.
  - [`SettingsApp.qml`](quickshell/.config/quickshell/SettingsApp.qml) desliga a miniatura estática do papel de parede quando o `hypr-liquid-glass` está ativo para refratar ao vivo o que estiver realmente atrás da janela, enquanto [`Wall.qml`](quickshell/.config/quickshell/Wall.qml) segue lendo o wallpaper do Noctalia (`~/.local/state/noctalia/settings.toml`) nos cards de prévia.
  - A janela de Configurações do Noctalia (`Super + Z`) combina `settings_window_translucent = true` com regra de classe independente de idioma (`0.82 / 0.76`) para manter contraste limpo nos dois temas.
- **Noctalia enxuto, glassy e sem redundâncias:**
  - Barra em cápsulas flutuantes (`background_opacity = 0.0`, `capsule = true`, `capsule_opacity = 0.28`, `center = []`, `dead_zone.click_through = true`) e painéis sem halo escuro (`shadow = false`, `popup_shadows = false`) para bordas nítidas no shader.
  - Relógio duplicado, widget de mídia na barra e OSD de troca de faixa (`osd.kinds.media = false`) desativados, mantendo os OSDs de volume e brilho ativos.
  - Daemon de notificações do Noctalia desligado (`notification.enable_daemon = false`) e aba de Notificações oculta no painel lateral (`control_center.hidden_tabs = [ "notifications" ]`), deixando `org.freedesktop.Notifications` exclusivo para o Quickshell.
- **Amigável a jogos em tela cheia:**
  - Em fullscreen opaco, a ilha na camada superior fica oculta, ondas de notificação são bloqueadas e efeitos extras pausam automaticamente.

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
- **Distros:** o `install.sh` e o pacman hook foram feitos para **Arch Linux / CachyOS**. Em outras distros com Hyprland `0.57+` (Lua), Quickshell `0.3+` e Noctalia `5.8+`, aplique os pacotes com GNU Stow e compile `~/src/hypr-liquid-glass` manualmente.
- **NVIDIA:** as variáveis de ambiente para GPU NVIDIA (`GBM_BACKEND`, `__GLX_VENDOR_LIBRARY_NAME`, `LIBVA_DRIVER_NAME`, `__GL_GSYNC_ALLOWED`) vêm comentadas por padrão em [`hypr/.config/hypr/config/environment.lua`](hypr/.config/hypr/config/environment.lua) — descomente conforme o seu hardware.
- **Layout de teclado:** revise `kb_layout` e `kb_variant` em [`hypr/.config/hypr/config/inputs.lua`](hypr/.config/hypr/config/inputs.lua) (o padrão atual é `us` / `intl`).

---

## Estrutura GNU Stow do repositório

```text
~/dotfiles/
├── hypr/.config/hypr/              # Config Lua do Hyprland (hyprland.lua, config/*.lua, shell-settings.json, xdph.conf)
├── quickshell/.config/quickshell/  # Dynamic Island isolada + traduções pt-BR/EN/RU + shaders de vidro
├── noctalia/.config/noctalia/      # Barra em cápsulas glassy + daemon/aba de notificações e OSD de mídia desativados
├── kitty/.config/kitty/            # Config visual translúcida do Kitty + tema Noctalia
├── fish/.config/fish/              # Config portável do Fish (compatível com Arch e CachyOS)
├── local-bin/.local/bin/           # Script auxiliar rebuild-hypr-liquid-glass
├── patches/                        # Patch híbrido do liquid-glass + BASE_COMMIT.txt
├── hooks/                          # Template de pacman hook (90-rebuild-hypr-liquid-glass.hook.in)
├── screenshots/                    # Galerias de capturas por idioma (en/ e pt-BR/)
├── DEPENDENCIES.md                 # Lista curada de pacotes (oficiais e AUR)
├── install.sh                      # Instalador seguro com backup, --dry-run e seletor de idioma
├── README.md                       # Documentação em inglês
└── README.pt-BR.md                 # Documentação em português do Brasil
```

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
./install.sh --stow          # Move arquivos conflitantes para ~/.local/state/dotfiles-backup-<ts>/ e roda GNU Stow
./install.sh --lang pt-BR    # Atualiza apenas o idioma persistido em shell-settings.json
./install.sh --build-plugin  # Clona hypr-liquid-glass no BASE_COMMIT, aplica o patch híbrido e compila o .so
./install.sh --install-hook  # Renderiza e instala /etc/pacman.d/hooks/90-rebuild-hypr-liquid-glass.hook via sudo
```

### 5. Faça logout e login no Hyprland
O `hyprland.lua` carrega `~/src/hypr-liquid-glass/liquid-glass.so` automaticamente e o `autostart.lua` inicia `env QS_LAYER_GLASS=1 qs` antes do `noctalia` para o Quickshell assumir `org.freedesktop.Notifications` sem disputa.

---

## Configuração de monitores

O repositório vem com detecção automática (`preferred` / `auto`) para funcionar de imediato em qualquer monitor.

1. Descubra os nomes reais das suas saídas com:
   ```sh
   hyprctl monitors
   ```
2. **Layout no Hyprland:** edite [`hypr/.config/hypr/config/monitors.lua`](hypr/.config/hypr/config/monitors.lua) usando [`hypr/.config/hypr/config/monitors.lua.example`](hypr/.config/hypr/config/monitors.lua.example) como modelo e, se quiser fixar workspaces por monitor, preencha `MONITOR1` / `MONITOR2` em [`hypr/.config/hypr/config/variables.lua`](hypr/.config/hypr/config/variables.lua).
3. **Monitor da Dynamic Island (multi-monitor):** por padrão a ilha abre na primeira tela reportada pelo Qt (`Quickshell.screens[0]`). Para travá-la em uma saída específica (ex.: `DP-1`), passe `QS_MONITOR` em [`hypr/.config/hypr/config/autostart.lua`](hypr/.config/hypr/config/autostart.lua):
   ```lua
   hl.exec_cmd("env QS_LAYER_GLASS=1 QS_MONITOR=DP-1 qs")
   ```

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

### Dynamic Island e Noctalia
| Atalho | Ação |
|---|---|
| `Super + N` | Abrir/fechar painel central da Dynamic Island (Mídia, Prateleira, Timer, Calendário, Notificações) |
| `Super + I` | Abrir/fechar configurações do vidro e da Dynamic Island (`pt-BR` / `EN` / `RU`) |
| `Super + Space` | Lançador de aplicativos do Noctalia |
| `Super + .` | Seletor de emojis do Noctalia (`launcher /emo`) |
| `Super + X` | Central de controle do Noctalia |
| `Super + Z` | Configurações do Noctalia |
| `Super + Tab` | Alternador de janelas do Noctalia |
| `Super + V` | Histórico da área de transferência (Noctalia) |
| `Super + Shift + W` | Seletor de papel de parede (Noctalia) |
| `Super + A` | Atalho da central de notificações do Noctalia *(aba oculta por padrão)* |
| `Super + L` | Bloquear sessão (Noctalia) |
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
| `Super + Shift + S` | Captura de região (Noctalia) |
| `Super + Ctrl + Shift + S` | Captura de tela cheia (Noctalia) |
| `Super + P` | Seletor de cor (`hyprpicker -a -n`) |

### Janelas, workspaces e hardware
| Atalho | Ação |
|---|---|
| `Super + Q` / `Super + Escape` | Fechar janela ativa / encerrar alvo clicado (`hyprctl kill`) |
| `Super + F` / `Super + D` | Tela cheia real / tela cheia maximizada (`mode = 1`) |
| `Super + Alt + Space` / `Super + J` | Alternar flutuante-lado a lado / alternar divisão |
| `Super + Setas` / `Alt + Tab` | Mover foco / alternar próxima janela |
| `Super + Shift + Setas` | Mover janela na direção escolhida |
| `Super + Botão Esq.` / `Botão Dir.` | Arrastar / redimensionar janela com o mouse |
| `Super + 1…4` / `Super + Ctrl + 1…4` | Focar workspace (absoluto / relativo ao monitor) |
| `Super + Ctrl + Esq. / Dir. / Baixo` | Workspace anterior / próximo / vazio no monitor |
| `Super + Ctrl + Shift + 1…4` *(ou `Esq.` / `Dir.`)* | Mover janela para workspace (`Super + Shift + Alt + 1…4` sem seguir) |
| `Super + Scroll` / `Super + Shift + Scroll` | Trocar workspace / mover janela entre monitores |
| `Super + S` | Alternar workspace especial (scratchpad) |
| `XF86Audio*` / `XF86MonBrightness*` | Volume, mudo, microfone, mídia e brilho *(funcionam na tela bloqueada)* |

> **Dica:** para adicionar um atalho dedicado enviando a janela ativa para a Prateleira da Dynamic Island, adicione no `binds.lua`:
> ```lua
> hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("qs ipc call shelf stashWindow"))
> ```

---

## Patch Notes (`v2.0 — Liquid State`)

- Calibração óptica em tela cheia do `liquid_glass` para janelas e layers (`clarity = 0.52`, `magnify = 0.035`, `bevel = 44`, `layer_blur = 0.22`, `saturation = 1.22`) em `hyprland.lua` (`shell-generated.lua` mantido desconectado por projeto).
- Sincronia bidirecional de tema Claro ↔ Escuro entre Quickshell (`AppearancePage.qml`) e Noctalia (`hooks.theme_mode_changed`), unificação das cápsulas em `surface_container` e ajuste de contraste dos textos secundários no modo Claro (`Theme.qml`, `GlassCard.qml`).
- Remoção do papel de parede estático no fundo do `SettingsApp.qml` quando o `hypr-liquid-glass` está ativo e vidro translúcido nas Configurações do Noctalia (`settings_window_translucent = true` + regra por classe `0.82 / 0.76`).
- Correção pontual do anotador `swash` em locales com vírgula decimal e modo Claro (`env LC_NUMERIC=C` nas chamadas do Noctalia + `opacity = "1.0 override"` em `windowrules.lua`; rode `pkill -x swash` uma vez caso exista instância antiga `dev.lemmy.swash` ativa em background no D-Bus).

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
