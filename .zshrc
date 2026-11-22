# --------------------------------------------------------ZCOMET SETUP--------------------------------------------------------
if [[ ! -e ~/.zcomet/bin ]]; then
  git clone --depth=1 https://github.com/agkozak/zcomet.git ~/.zcomet/bin
fi
source ${ZDOTDIR:-${HOME}}/.zcomet/bin/zcomet.zsh

# -------------------------------------------------------HISTORY--------------------------------------------------------------
HISTSIZE=1000
HISTFILE=~/.histfile
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory sharehistory hist_ignore_space \
       hist_ignore_all_dups hist_save_no_dups hist_ignore_dups hist_find_no_dups

# -------------------------------------------------------PLUGINS--------------------------------------------------------------
ZSH_AUTOSUGGEST_MANUAL_REBIND=1

zcomet load zsh-users/zsh-syntax-highlighting
zcomet load zsh-users/zsh-autosuggestions

zcomet compinit

zcomet load Aloxaf/fzf-tab

# -------------------------------------------------------FZF------------------------------------------------------------------
if [[ ! -f ~/.fzf-zsh-cache ]]; then
  fzf --zsh > ~/.fzf-zsh-cache
fi
source ~/.fzf-zsh-cache

# -------------------------------------------------------VI MODE--------------------------------------------------------------
bindkey -v
export KEYTIMEOUT=1

# -------------------------------------------------------TOOLS--------------------------------------------------------------
# zoxide
if command -v zoxide &>/dev/null; then
    eval "$(zoxide init zsh)"
else
    curl -sSfL https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | sh \
        && eval "$(zoxide init zsh)"
fi

# fnm
FNM_PATH="$HOME/.local/share/fnm"
if [[ -d "$FNM_PATH" ]]; then
    export PATH="$FNM_PATH:$PATH"
    eval "$(fnm env --use-on-cd --shell zsh)"
fi

export QT_QPA_PLATFORMTHEME=qt6ct
export TERMINAL="$(where alacritty)"
export TerminalEmulator="$(which alacritty)"
export EDITOR="$(where nvim)"

# ----------------------------------------------------ALIASES-----------------------------------------------------------------
# alias yayf="yay -Slq | fzf --multi --preview 'yay -Si {1}' | xargs -ro yay -S"
alias cd="z"
alias shutdown="shutdown -h now"
alias ls="ls -lh --color=always --group-directories-first"
alias mkdir="mkdir -p"
alias sudo='doas'
bindkey -s '^f' 'tmux-sessionizer\n'

# -------------------------------------------------------PROMPT---------------------------------------------------------------

PROMPT='%F{#f6c177}%d%F{reset} %F{#f6c177}~ '
print -P "%F{#eb6f92}[%*]%F{reset} Здравей, %F{#31748f}%n%F{reset}@%F{#9ccfd8}%m"

# -------------------------------------------------------SDKMAN---------------------------------------------------------------
if [[ ! -e ~/.sdkman/bin ]]; then
  curl -s "https://get.sdkman.io" | zsh
fi
export SDKMAN_DIR="$HOME/.sdkman"
sdk() {
  unfunction sdk
  source "$HOME/.sdkman/bin/sdkman-init.sh"
  sdk "$@"
}

# -------------------------------------------------------PATHS----------------------------------------------------------------
export PATH="$HOME/.config/composer/vendor/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.local/bin/scripts:$PATH"

. "$HOME/.local/bin/env"

# Added by LM Studio CLI tool (lms)
export PATH="$PATH:/home/xeliotrop/.lmstudio/bin"
