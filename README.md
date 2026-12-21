# Hyprland Liquid Glass + Dynamic Island (pt-BR) + Noctalia Glassy

Dotfiles portáveis (estruturados para **GNU Stow**) combinando **Hyprland (Lua)**, o plugin de refração real **hypr-liquid-glass** em modo híbrido, uma **Dynamic Island** em **Quickshell** totalmente localizada em **Português do Brasil (`pt-BR`)** e a barra/painel do **Noctalia** em cápsulas translúcidas flutuantes.

---

## Destaques do setup

- **Liquid glass real no compositor (modo híbrido):**
  - A Dynamic Island (`quickshell-glass-*`) usa o protocolo **Exact** do `hypr-liquid-glass`.
  - As cápsulas flutuantes e painéis do Noctalia (`noctalia-*`) recebem refração real por alfa (`drawLayerGlass`) ao mesmo tempo, graças ao patch em [`patches/hypr-liquid-glass-hybrid.patch`](patches/hypr-liquid-glass-hybrid.patch).
- **Dynamic Island isolada e localizada (`pt-BR`, `EN`, `RU`):**
  - Pílula recolhida com data e relógio 24h (`dom, 20 dez · 16:24`), equalizador na cor da capa e flash de nova faixa via MPRIS (`LyrxStore` desativado para eliminar avisos).
  - Painel expandido (`Super+N`): player MPRIS colorido pela capa, **Prateleira** (drag & drop de arquivos/imagens/links/textos), **Timer** (`1 m` até `1 h`), calendário mensal em português e histórico de notificações com onda na tela.
  - Idioma padrão persistido em `pt-BR`, alternável em `Super+I` → **Aparência**.
- **Noctalia enxuto e sem redundâncias:**
  - Barra superior em cápsulas translúcidas (`background_opacity = 0.0`, `capsule = true`, `capsule_opacity = 0.28`), centro livre (`center = []`) com `click_through = true` para encaixar a ilha sem sobreposição.
  - Relógio, widget de mídia e OSD de troca de faixa desativados no Noctalia (mantendo OSD de volume/brilho ativos).
  - Daemon de notificações do Noctalia desligado (`[notification] enable_daemon = false`) e aba de Notificações oculta no painel lateral (`hidden_tabs = [ "notifications" ]`), deixando `org.freedesktop.Notifications` exclusivo para a Dynamic Island.
- **Amigável a jogos em tela cheia:**
  - Em fullscreen real (opaco), a ilha fica oculta, ondas de notificação são bloqueadas e efeitos extras pausam automaticamente.

---

## Screenshots

*(Adicione suas capturas de tela em `screenshots/` e referencie-as aqui depois.)*

---

## Pré-requisitos e versões testadas

Testado em **CachyOS / Arch Linux** com:

| Componente | Versão testada |
|---|---|
| Hyprland (config Lua) | `0.57.2` |
| Noctalia | `5.8.0` |
| Quickshell | `0.3.2` |
| GCC (`-std=c++26`) | `16.2.1` |
| `hypr-liquid-glass` (commit base) | `c60041b678636bfaf945cf100899b45e65246e34` |

Veja a lista curada de pacotes oficiais e AUR em [`DEPENDENCIES.md`](DEPENDENCIES.md).

---

## Estrutura do repositório (GNU Stow)

```text
~/dotfiles/
├── hypr/.config/hypr/          # Hyprland em Lua (hyprland.lua, config/*.lua, shell-settings.json)
├── quickshell/.config/quickshell/  # Dynamic Island isolada + tradução pt-BR/EN/RU
├── noctalia/.config/noctalia/  # Barra em cápsulas glassy + daemon/aba de notificações desativados
├── kitty/.config/kitty/        # Config visual translúcida do Kitty + tema Noctalia
├── fish/.config/fish/          # Config limpa do Fish (compatível com Arch e CachyOS)
├── local-bin/.local/bin/       # Script rebuild-hypr-liquid-glass
├── patches/                    # Patch híbrido do hypr-liquid-glass + BASE_COMMIT.txt
├── hooks/                      # Template 90-rebuild-hypr-liquid-glass.hook.in
├── screenshots/                # Pasta reservada para capturas de tela
├── DEPENDENCIES.md             # Dependências curadas (Arch/CachyOS e AUR)
└── install.sh                  # Instalador seguro com backup automático e --dry-run
```

---

## Instalação passo a passo

### 1. Instale as dependências
Siga o comando correspondente à sua distro em [`DEPENDENCIES.md`](DEPENDENCIES.md).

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
```sh
./install.sh --all
```

Ou rode por etapas:
```sh
./install.sh --stow          # Faz backup com timestamp de conflitos e aplica symlinks
./install.sh --build-plugin  # Clona hypr-liquid-glass no commit base, aplica o patch e compila
./install.sh --install-hook  # Gera e instala /etc/pacman.d/hooks/90-rebuild-hypr-liquid-glass.hook
```

### 5. Faça logout e login no Hyprland
O plugin `liquid-glass.so` é carregado automaticamente pelo `hyprland.lua` e o `autostart.lua` inicia `QS_LAYER_GLASS=1 qs` antes do `noctalia` para garantir posse limpa do D-Bus de notificações.

---

## Configuração de monitores

Os dotfiles vêm configurados de forma portável (`preferred` / `auto`) para não travar o layout de ninguém.

1. Descubra o nome das suas saídas com:
   ```sh
   hyprctl monitors
   ```
2. **Hyprland:** adapte [`hypr/.config/hypr/config/monitors.lua`](hypr/.config/hypr/config/monitors.lua) usando [`hypr/.config/hypr/config/monitors.lua.example`](hypr/.config/hypr/config/monitors.lua.example) como modelo e, se quiser workspaces fixos por monitor, preencha `MONITOR1` / `MONITOR2` em [`hypr/.config/hypr/config/variables.lua`](hypr/.config/hypr/config/variables.lua).
3. **Dynamic Island (multi-monitor):** por padrão a ilha abre no primeiro monitor reportado pelo Qt (`Quickshell.screens[0]`). Para travá-la no seu monitor principal (por exemplo `DP-1`), passe `QS_MONITOR` no `autostart.lua`:
   ```lua
   hl.exec_cmd("env QS_LAYER_GLASS=1 QS_MONITOR=DP-1 qs")
   ```

---

## Recompilação após atualizações do Hyprland

Plugins C++ do Hyprland precisam ser compilados exatamente contra a versão instalada do `hyprland`.

- Com o pacman hook instalado (`./install.sh --install-hook`), toda vez que `hyprland`, `hyprland-git` ou `hyprland-cachyos` atualizar, o pacman executa automaticamente:
  ```sh
  /usr/bin/runuser -u <seu-usuario> -- /home/<seu-usuario>/.local/bin/rebuild-hypr-liquid-glass
  ```
- Para recompilar manualmente a qualquer momento:
  ```sh
  ~/.local/bin/rebuild-hypr-liquid-glass
  ```
- **Importante:** após uma recompilação, faça **logout e login** no Hyprland para carregar o novo `liquid-glass.so` em memória. Se o Hyprland atualizar para uma versão que mude símbolos internos do plugin, confira o commit base em [`patches/BASE_COMMIT.txt`](patches/BASE_COMMIT.txt) e atualize o repositório upstream em `~/src/hypr-liquid-glass`.

---

## Atalhos principais

Confirmados diretamente em [`hypr/.config/hypr/config/binds.lua`](hypr/.config/hypr/config/binds.lua):

| Atalho | Ação |
|---|---|
| `Super + N` | Abrir/fechar painel da Dynamic Island (Mídia, Prateleira, Timer, Calendário, Notificações) |
| `Super + I` | Abrir configurações do vidro e da Dynamic Island (`pt-BR` / `EN` / `RU`) |
| `Super + Return` | Terminal (`kitty`) |
| `Super + E` | Gerenciador de arquivos (`dolphin`) |
| `Super + W` | Navegador (`brave`) |
| `Super + Space` | Lançador de aplicativos (Noctalia) |
| `Super + X` | Central de controle (Noctalia) |
| `Super + Z` | Configurações do Noctalia |
| `Super + V` | Histórico da área de transferência (Noctalia) |
| `Super + Shift + W` | Seletor de papel de parede (Noctalia) |
| `Super + Shift + S` | Captura de região (Noctalia) |
| `Super + Ctrl + Shift + S` | Captura de tela cheia (Noctalia) |
| `Super + P` | Seletor de cor (`hyprpicker`) |
| `Super + Q` | Fechar janela ativa |
| `Super + F` | Tela cheia real |
| `Super + D` | Tela cheia maximizada (`mode = 1`) |
| `Super + Alt + Space` | Alternar janela flutuante / lado a lado |
| `Super + S` | Alternar workspace especial (scratchpad) |
| `Super + 1…4` | Trocar para o workspace 1–4 |
| `Super + L` | Bloquear sessão (Noctalia) |
| `Super + Alt + C` | Menu de sessão / energia (Noctalia) |

*(Dica: caso queira um atalho dedicado para enviar a janela ativa para a Prateleira da ilha, adicione `hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("qs ipc call shelf stashWindow"))` no `binds.lua`.)*

---

## Próximos passos (em construção)

- **Dolphin / Qt:** seção futura documentando integração de tema Qt6/Kvantum, transparência e ícones do Dolphin em harmonia com o tema dinâmico do Noctalia.

---

## Créditos

Este setup combina e adapta projetos incríveis da comunidade open-source:

- **[Hyprland](https://hypr.land)** — compositor Wayland dinâmico com configuração em Lua.
- **[Noctalia](https://noctalia.dev)** — desktop shell modular em cápsulas translúcidas e geração dinâmica de paletas.
- **[Quickshell](https://quickshell.org)** — toolkit QtQuick/Wayland para componentes de shell.
- **[nevernight1337-dev/hypr-liquid-glass](https://github.com/nevernight1337-dev/hypr-liquid-glass)** — plugin GLESv2 de refração liquid glass para Hyprland.
- **[nevernight1337-dev/hypr-dots](https://github.com/nevernight1337-dev/hypr-dots)** — base da Dynamic Island em Quickshell (adaptada aqui em modo isolado e traduzida para `pt-BR`).
- **[bilalgursen/liquid-glass](https://github.com/bilalgursen/liquid-glass)** — shaders originais de liquid glass (MIT).
