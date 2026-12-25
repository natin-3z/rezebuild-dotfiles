#!/usr/bin/env bash
set -euo pipefail

# Instalador seguro para estes dotfiles (GNU Stow --no-folding + templates + hypr-liquid-glass + pacman hook).
# Nunca remove pastas do usuário: qualquer arquivo conflitante em ~/.config ou ~/.local/bin
# é movido para um backup com timestamp antes de aplicar symlinks.

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STOW_PACKAGES=(hypr quickshell noctalia kitty fish local-bin)
PLUGIN_DIR="${HYPR_LIQUID_GLASS_DIR:-$HOME/src/hypr-liquid-glass}"
BASE_META="$DOTFILES_DIR/patches/BASE_COMMIT.txt"
PATCH_FILE="$DOTFILES_DIR/patches/hypr-liquid-glass-hybrid.patch"
HOOK_TEMPLATE="$DOTFILES_DIR/hooks/90-rebuild-hypr-liquid-glass.hook.in"
HOOK_DEST="/etc/pacman.d/hooks/90-rebuild-hypr-liquid-glass.hook"
TEMPLATE_SHELL_SETTINGS="$DOTFILES_DIR/templates/shell-settings.json"
TEMPLATE_KITTY_THEME="$DOTFILES_DIR/templates/kitty-noctalia.conf"

DRY_RUN=0
DO_STOW=0
DO_PLUGIN=0
DO_HOOK=0
LANG_CHOICE=""
CONFLICTS_FOUND=0

usage() {
    cat <<'EOF'
Uso: ./install.sh [opções]

AVISO:
  - Execute sempre como usuário comum (NÃO rode com sudo).
  - Antes de criar symlinks, arquivos existentes nos destinos são movidos para
    ~/.local/state/dotfiles-backup-<timestamp>/ (nada é apagado).

Opções:
  --dry-run        Simula as ações escolhidas sem alterar nenhum arquivo
  --stow           Faz backup de conflitos, aplica GNU Stow (--no-folding) e inicializa templates
  --build-plugin   Clona ~/src/hypr-liquid-glass no commit base, aplica o patch e compila
  --install-hook   Gera e instala o pacman hook em /etc/pacman.d/hooks/ (usa sudo)
  --lang <idioma>  Define o idioma da Dynamic Island (auto, en, pt-BR, ru)
  --all            Executa --stow, --build-plugin e --install-hook em sequência
  -h, --help       Mostra esta ajuda

Exemplo recomendado:
  ./install.sh --dry-run --all
  ./install.sh --all
EOF
}

log()  { printf '[dotfiles] %s\n' "$*"; }
warn() { printf '[dotfiles] AVISO: %s\n' "$*" >&2; }
die()  { printf '[dotfiles] ERRO: %s\n' "$*" >&2; exit 1; }

normalize_language() {
    case "$1" in
        auto|en|pt-BR|ru)       printf "%s" "$1" ;;
        pt|pt_BR|pt-br|ptbr)    printf "pt-BR" ;;
        en_US|en-US)            printf "en" ;;
        ru_RU|ru-RU)            printf "ru" ;;
        *) return 1 ;;
    esac
}

choose_language() {
    if [[ -n "$LANG_CHOICE" ]]; then
        return 0
    fi

    if [[ ! -t 0 ]]; then
        return 0
    fi

    printf "\n[dotfiles] Select Dynamic Island language / Escolha o idioma da ilha:\n"
    printf "  1) auto  (follow system \$LANG / seguir idioma do sistema)\n"
    printf "  2) en    (English)\n"
    printf "  3) pt-BR (Português do Brasil)\n"
    printf "  4) ru    (Русский)\n"
    printf "  [Enter = keep current / manter atual]: "
    local answer=""
    read -r answer || true
    answer="${answer//[[:space:]]/}"
    case "$answer" in
        1|auto)                 LANG_CHOICE="auto" ;;
        2|en)                   LANG_CHOICE="en" ;;
        3|pt|pt-BR|pt-br|ptbr)  LANG_CHOICE="pt-BR" ;;
        4|ru)                   LANG_CHOICE="ru" ;;
        "")                     LANG_CHOICE="" ;;
        *)
            warn "Opção inválida ($answer); mantendo o idioma atual."
            LANG_CHOICE=""
            ;;
    esac
}

seed_template() {
    local src="$1"
    local dest="$2"

    [[ -f "$src" ]] || die "Template não encontrado: $src"

    if [[ -e "$dest" || -L "$dest" ]]; then
        if [[ -L "$dest" ]]; then
            local resolved
            resolved="$(readlink -f "$dest" 2>/dev/null || true)"
            if [[ "$resolved" == "$DOTFILES_DIR/"* ]]; then
                if (( DRY_RUN )); then
                    log "[dry-run] Substituiria symlink mutável $dest por cópia local de $src"
                else
                    rm -f "$dest"
                    mkdir -p "$(dirname "$dest")"
                    cp "$src" "$dest"
                    log "Symlink mutável substituído por cópia local: $dest"
                fi
                return 0
            fi
        fi
        log "Template preservado (destino já existe): $dest"
        return 0
    fi

    if (( DRY_RUN )); then
        log "[dry-run] Seed de template: $src -> $dest"
    else
        mkdir -p "$(dirname "$dest")"
        cp "$src" "$dest"
        log "Template inicializado: $dest"
    fi
}

seed_templates() {
    seed_template "$TEMPLATE_SHELL_SETTINGS" "$HOME/.config/hypr/shell-settings.json"
    seed_template "$TEMPLATE_KITTY_THEME" "$HOME/.config/kitty/themes/noctalia.conf"
}

apply_language() {
    [[ -n "$LANG_CHOICE" ]] || return 0

    local settings_file="$HOME/.config/hypr/shell-settings.json"
    if [[ ! -f "$settings_file" ]]; then
        seed_template "$TEMPLATE_SHELL_SETTINGS" "$settings_file"
    fi

    if (( DRY_RUN )); then
        log "[dry-run] Definiria \"language\": \"$LANG_CHOICE\" em $settings_file"
        return 0
    fi

    [[ -f "$settings_file" ]] || die "Arquivo não encontrado: $settings_file"
    command -v python3 >/dev/null 2>&1 || die "python3 é necessário para atualizar shell-settings.json."

    python3 - "$settings_file" "$LANG_CHOICE" <<'PYEOF'
import json, sys
path, lang = sys.argv[1], sys.argv[2]
with open(path, "r", encoding="utf-8") as f:
    data = json.load(f)
data["language"] = lang
with open(path, "w", encoding="utf-8") as f:
    json.dump(data, f, ensure_ascii=False, indent=4)
    f.write("\n")
PYEOF
    log "Idioma da Dynamic Island definido para $LANG_CHOICE em $settings_file"
}

if [[ $# -eq 0 ]]; then
    usage
    exit 0
fi

while [[ $# -gt 0 ]]; do
    case "$1" in
        --dry-run)      DRY_RUN=1 ;;
        --stow)         DO_STOW=1 ;;
        --build-plugin) DO_PLUGIN=1 ;;
        --install-hook) DO_HOOK=1 ;;
        --lang)
            [[ $# -ge 2 ]] || die "A opção --lang exige um valor (auto, en, pt-BR ou ru)."
            LANG_CHOICE="$2"
            shift
            ;;
        --lang=*)
            LANG_CHOICE="${1#*=}"
            ;;
        --all)          DO_STOW=1; DO_PLUGIN=1; DO_HOOK=1 ;;
        -h|--help)      usage; exit 0 ;;
        *)              die "Opção desconhecida: $1 (use --help)" ;;
    esac
    shift
done

if [[ "${EUID:-$(id -u)}" -eq 0 ]]; then
    die "Não execute ./install.sh como root/sudo. O script pede sudo apenas ao instalar o pacman hook."
fi

if [[ -n "$LANG_CHOICE" ]]; then
    if ! normalized_lang="$(normalize_language "$LANG_CHOICE")"; then
        die "Idioma inválido: $LANG_CHOICE (use: auto, en, pt-BR ou ru)."
    fi
    LANG_CHOICE="$normalized_lang"
fi

if (( DO_STOW == 0 && DO_PLUGIN == 0 && DO_HOOK == 0 )) && [[ -z "$LANG_CHOICE" ]]; then
    warn "Nenhuma ação selecionada (combine --dry-run com --stow, --build-plugin, --install-hook, --lang ou --all)."
    usage
    exit 1
fi

backup_conflicts_for_pkg() {
    local pkg="$1"
    local backup_root="$2"
    local pkg_dir="$DOTFILES_DIR/$pkg"
    local -a moved_parent_links=()

    # 1. Proteger diretórios-pai que sejam symlinks (evita mover arquivos de dentro de um alvo externo
    #    ou manter diretórios dobrados antigos que impeçam --no-folding).
    while IFS= read -r -d '' srcdir; do
        local reldir="${srcdir#"$pkg_dir/"}"
        [[ "$reldir" == "$srcdir" || -z "$reldir" ]] && continue
        local destdir="$HOME/$reldir"

        local skip_dir=0
        local p
        for p in "${moved_parent_links[@]}"; do
            if [[ "$reldir" == "$p"/* ]]; then
                skip_dir=1
                break
            fi
        done
        (( skip_dir )) && continue

        if [[ -L "$destdir" ]]; then
            local resolved_dir
            resolved_dir="$(readlink -f "$destdir" 2>/dev/null || true)"
            CONFLICTS_FOUND=$((CONFLICTS_FOUND + 1))
            moved_parent_links+=("$reldir")
            if [[ "$resolved_dir" == "$DOTFILES_DIR/"* ]]; then
                if (( DRY_RUN )); then
                    log "[dry-run] Desdobraria symlink de diretório antigo: $destdir (apontava para $resolved_dir)"
                else
                    rm "$destdir"
                    log "Symlink de diretório desdobrado para --no-folding: $destdir"
                fi
            else
                local bdir="$backup_root/$reldir"
                if (( DRY_RUN )); then
                    log "[dry-run] Backup de symlink de diretório externo: $destdir -> $bdir"
                else
                    mkdir -p "$(dirname "$bdir")"
                    mv "$destdir" "$bdir"
                    log "Backup de symlink de diretório salvo: $destdir -> $bdir"
                fi
            fi
        fi
    done < <(find "$pkg_dir" -mindepth 1 -type d -print0 | sort -z)

    # 2. Fazer backup de arquivos conflitantes no destino.
    while IFS= read -r -d '' src; do
        local rel="${src#"$pkg_dir/"}"
        local dest="$HOME/$rel"

        local under_moved=0
        local p
        for p in "${moved_parent_links[@]}"; do
            if [[ "$rel" == "$p"/* ]]; then
                under_moved=1
                break
            fi
        done
        (( under_moved )) && continue

        if [[ -e "$dest" || -L "$dest" ]]; then
            if [[ -L "$dest" ]]; then
                local resolved
                resolved="$(readlink -f "$dest" 2>/dev/null || true)"
                if [[ "$resolved" == "$src" ]]; then
                    continue
                fi
            fi
            CONFLICTS_FOUND=$((CONFLICTS_FOUND + 1))
            local bdest="$backup_root/$rel"
            if (( DRY_RUN )); then
                log "[dry-run] Backup: $dest -> $bdest"
            else
                mkdir -p "$(dirname "$bdest")"
                mv "$dest" "$bdest"
                log "Backup salvo: $dest -> $bdest"
            fi
        fi
    done < <(find "$pkg_dir" -type f -print0)
}

run_stow() {
    command -v stow >/dev/null 2>&1 || die "GNU Stow não encontrado. Instale com: sudo pacman -S stow"

    local ts backup_root
    ts="$(date +%Y%m%d-%H%M%S)"
    backup_root="$HOME/.local/state/dotfiles-backup-$ts"
    CONFLICTS_FOUND=0

    if (( DRY_RUN )); then
        log "[dry-run] Garantiria diretórios base: $HOME/.config, $HOME/.local/bin, $HOME/.local/state"
    else
        mkdir -p "$HOME/.config" "$HOME/.local/bin" "$HOME/.local/state"
    fi

    log "Verificando conflitos antes de aplicar GNU Stow (backup em $backup_root)..."
    for pkg in "${STOW_PACKAGES[@]}"; do
        backup_conflicts_for_pkg "$pkg" "$backup_root"
    done

    if (( DRY_RUN )); then
        if (( CONFLICTS_FOUND > 0 )); then
            log "[dry-run] $CONFLICTS_FOUND conflito(s) listado(s) acima seriam movidos para backup antes do stow."
            log "[dry-run] Executaria: stow --no-folding --restow --verbose --dir=$DOTFILES_DIR --target=$HOME ${STOW_PACKAGES[*]}"
            log "[dry-run] (Simulação 'stow --no' omitida porque arquivos conflitantes não são movidos em --dry-run.)"
        else
            log "[dry-run] Nenhum conflito encontrado. Simulando stow --no-folding:"
            stow --no-folding --no --verbose --dir="$DOTFILES_DIR" --target="$HOME" "${STOW_PACKAGES[@]}"
        fi
    else
        stow --no-folding --restow --verbose --dir="$DOTFILES_DIR" --target="$HOME" "${STOW_PACKAGES[@]}"
        log "Pacotes aplicados com GNU Stow (--no-folding)."
    fi
}

run_build_plugin() {
    command -v git >/dev/null 2>&1        || die "git não encontrado."
    command -v make >/dev/null 2>&1       || die "make não encontrado (instale base-devel)."
    command -v g++ >/dev/null 2>&1        || die "g++ não encontrado (instale base-devel)."
    command -v pkg-config >/dev/null 2>&1 || die "pkg-config não encontrado (instale base-devel / pkgconf)."

    # shellcheck disable=SC1090
    source "$BASE_META"
    [[ -n "${UPSTREAM_REPO:-}" && -n "${BASE_COMMIT:-}" ]] || die "BASE_COMMIT.txt inválido."

    if (( DRY_RUN )); then
        log "[dry-run] Clonar $UPSTREAM_REPO em $PLUGIN_DIR (se não existir)"
        log "[dry-run] Checkout do commit base $BASE_COMMIT"
        log "[dry-run] Aplicar patch $PATCH_FILE"
        log "[dry-run] Compilar: make -C $PLUGIN_DIR clean && make -C $PLUGIN_DIR"
        return 0
    fi

    mkdir -p "$(dirname "$PLUGIN_DIR")"
    if [[ ! -d "$PLUGIN_DIR/.git" ]]; then
        log "Clonando hypr-liquid-glass em $PLUGIN_DIR..."
        git clone "$UPSTREAM_REPO" "$PLUGIN_DIR"
        git -C "$PLUGIN_DIR" checkout "$BASE_COMMIT"
    else
        log "Repositório já existe em $PLUGIN_DIR (mantendo working tree atual)."
    fi

    if git -C "$PLUGIN_DIR" apply --check "$PATCH_FILE" 2>/dev/null; then
        log "Aplicando patch híbrido ($PATCH_FILE)..."
        git -C "$PLUGIN_DIR" apply "$PATCH_FILE"
    elif git -C "$PLUGIN_DIR" apply --reverse --check "$PATCH_FILE" 2>/dev/null; then
        log "Patch híbrido já está aplicado em $PLUGIN_DIR."
    else
        warn "Não foi possível aplicar $PATCH_FILE automaticamente (possível divergência do commit base $BASE_COMMIT)."
        warn "Revise com: git -C $PLUGIN_DIR status && git -C $PLUGIN_DIR diff"
        exit 1
    fi

    log "Compilando liquid-glass.so..."
    make -C "$PLUGIN_DIR" clean
    make -C "$PLUGIN_DIR"
    log "Plugin compilado com sucesso: $PLUGIN_DIR/liquid-glass.so"
}

run_install_hook() {
    [[ -f "$HOOK_TEMPLATE" ]] || die "Template não encontrado: $HOOK_TEMPLATE"

    local target_user="${USER:-$(id -un)}"
    local rendered
    rendered="$(sed -e "s|__USER__|$target_user|g" -e "s|__HOME__|$HOME|g" "$HOOK_TEMPLATE")"

    if (( DRY_RUN )); then
        log "[dry-run] Hook gerado para $HOOK_DEST:"
        printf '%s\n' "$rendered"
        return 0
    fi

    local tmp
    tmp="$(mktemp)"
    trap 'rm -f "$tmp"' RETURN
    printf '%s\n' "$rendered" > "$tmp"

    log "Instalando pacman hook em $HOOK_DEST (pode solicitar senha sudo)..."
    sudo install -Dm644 "$tmp" "$HOOK_DEST"
    log "Pacman hook instalado em $HOOK_DEST."
}

if (( DO_STOW )); then
    run_stow
    seed_templates
    choose_language
    apply_language
elif [[ -n "$LANG_CHOICE" ]]; then
    apply_language
fi
(( DO_PLUGIN )) && run_build_plugin
(( DO_HOOK ))   && run_install_hook

log "Concluído! Faça logout e login no Hyprland para carregar o plugin e o autostart."
