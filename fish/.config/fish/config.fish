if test -f /usr/share/cachyos-fish-config/cachyos-config.fish
    source /usr/share/cachyos-fish-config/cachyos-config.fish
end

function fish_greeting
    if type -q fastfetch
        fastfetch --logo arch
    end
end

fish_add_path "$HOME/.local/bin"
