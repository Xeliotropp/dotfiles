# --------------------------------------------------------ZCOMET SETUP--------------------------------------------------------
if [[ ! -e ~/.zcomet/bin ]]; then
  git clone --depth=1 https://github.com/agkozak/zcomet.git ~/.zcomet/bin
fi
source ${ZDOTDIR:-${HOME}}/.zcomet/bin/zcomet.zsh

# -------------------------------------------------------PATHS----------------------------------------------------------------
export PATH="$HOME/.config/composer/vendor/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.local/bin/scripts:$PATH"

# -------------------------------------------------------PLUGINS--------------------------------------------------------------
ZSH_AUTOSUGGEST_MANUAL_REBIND=1

zcomet load zsh-users/zsh-syntax-highlighting
zcomet load zsh-users/zsh-autosuggestions

zcomet compinit

zcomet load Aloxaf/fzf-tab

# -------------------------------------------------------HISTORY--------------------------------------------------------------
HISTSIZE=1000
HISTFILE=~/.histfile
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory sharehistory hist_ignore_space \
       hist_ignore_all_dups hist_save_no_dups hist_ignore_dups hist_find_no_dups

# -------------------------------------------------------FZF------------------------------------------------------------------
if [[ ! -f ~/.fzf-zsh-cache ]]; then
  fzf --zsh > ~/.fzf-zsh-cache
fi
source ~/.fzf-zsh-cache

# -------------------------------------------------------VI MODE--------------------------------------------------------------
bindkey -v
export KEYTIMEOUT=1

# -------------------------------------------------------TOOLS--------------------------------------------------------------
# FNM JavaScript Node version manager
# FNM_PATH="$HOME/.local/share/fnm"
# if [[ ! -x "$FNM_PATH/fnm" ]] && ! command -v fnm &>/dev/null; then
#   curl -fsSL https://fnm.vercel.app/install | bash -s -- --skip-shell
# fi
# if [[ -d "$FNM_PATH" ]]; then
#   export PATH="$FNM_PATH:$PATH"
#   eval "$(fnm env --use-on-cd --shell zsh)"
# fi
# 
# SDKMAN Java version manager
# if [[ ! -e ~/.sdkman/bin ]]; then
#   curl -s "https://get.sdkman.io" | zsh
# fi
# export SDKMAN_DIR="$HOME/.sdkman"
# sdk() {
#   unfunction sdk
#   source "$HOME/.sdkman/bin/sdkman-init.sh"
#   sdk "$@"
# }
# 
# UV Python version manager
# if ! command -v uv &>/dev/null; then
#   curl -LsSf https://astral.sh/uv/install.sh | env UV_NO_MODIFY_PATH=1 sh
# fi
# [[ -f "$HOME/.local/bin/env" ]] && . "$HOME/.local/bin/env"

# QT theme
export QT_QPA_PLATFORMTHEME=qt6ct

eval "$(pay-respects zsh --alias)"

# Terminal and editor
export TERMINAL="$(command -v kitty)"
export TerminalEmulator="$TERMINAL"
export EDITOR="$(command -v nvim)"

# ----------------------------------------------------ALIASES-----------------------------------------------------------------
alias yayf="yay -Slq | fzf --multi --preview 'yay -Si {1}' | xargs -ro yay -S"
alias ns="nix-search-tv print | fzf --preview 'nix-search-tv preview {}' --scheme history"
alias cd="z"
alias cdnix="cd dotfiles && nvim nixos"
alias cdbar="cd dotfiles/.config && nvim waybar"
alias cdhypr="cd dotfiles/.config && nvim hypr"
alias shutdown="shutdown -h now"
alias ls="ls -lh --color=always --group-directories-first"
alias mkdir="mkdir -p"
bindkey -s '^f' 'tmux-sessionizer\n'
alias nix-rebuild='sudo nixos-rebuild switch --flake ~/dotfiles/nixos'

# -------------------------------------------------------PROMPT---------------------------------------------------------------

PROMPT=$'%F{#eb6f92}[%*]%F{reset} %F{#f6c177}%d%f\n%F{#f6c177}~%f '
print -P " Здравей, %F{#31748f}%n%F{reset}@%F{#9ccfd8}%m"

# -------------------------------------------------------ZOXIDE---------------------------------------------------------------
if ! command -v zoxide &>/dev/null; then
  curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh
fi
command -v zoxide &>/dev/null && eval "$(zoxide init zsh)"
