if status is-interactive
    fish_vi_key_bindings

    alias ns="nix-search-tv print | fzf --preview 'nix-search-tv preview {}' --scheme history"
    alias cdnix="cd dotfiles && nvim nixos"
    alias cdvim="cd ~/dotfiles/.config && nvim nvim"
    alias cdbar="cd ~/dotfiles/.config && nvim waybar"
    alias cdhypr="cd ~/dotfiles/.config && nvim hypr"
    alias shutdown="shutdown -h now"
    alias ls="ls -lh --color=always --group-directories-first"
    alias mkdir="mkdir -p"
    alias nix-rebuild='sudo nixos-rebuild switch --flake ~/dotfiles/nixos'

    bind -M insert ctrl-f 'tmux-sessionizer; commandline -f repaint'
    bind -M default ctrl-f 'tmux-sessionizer; commandline -f repaint'

    zoxide init fish --cmd cd | source
end

if status is-login
    if test -z "$WAYLAND_DISPLAY"; and test "$XDG_VTNR" = 1
        exec start-hyprland
    end
end

function fish_mode_prompt; end
