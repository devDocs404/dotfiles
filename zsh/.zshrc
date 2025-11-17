# ┌─[ ZSH CONFIG ]──────────────┐
# │  • initializing…             │
# └──────────────────────────────┘

# ------------------------------------------------------
# Load theme state (safe with stow)
# ------------------------------------------------------
if [[ -f "$HOME/.zsh_theme_state" ]]; then
  source "$HOME/.zsh_theme_state"
else
  export TERMINAL_THEME="onedark"
fi
source "$HOME/.config/zsh/themes.zsh"

# ------------------------------------------------------
# Zinit (Plugin Manager)
# ------------------------------------------------------
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
if [ ! -d "$ZINIT_HOME" ]; then
   mkdir -p "$(dirname $ZINIT_HOME)"
   git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi
source "${ZINIT_HOME}/zinit.zsh"

# ------------------------------------------------------
# Plugins
# ------------------------------------------------------
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting
zinit light Aloxaf/fzf-tab

zinit snippet OMZL::git.zsh
zinit snippet OMZP::git
zinit snippet OMZP::sudo
zinit snippet OMZP::command-not-found
zinit snippet OMZP::aws
zinit snippet OMZP::kubectl
zinit snippet OMZP::kubectx

autoload -Uz compinit && compinit
zinit cdreplay -q

# ------------------------------------------------------
# Completion Styling
# ------------------------------------------------------
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'

# ------------------------------------------------------
# Starship Prompt
# ------------------------------------------------------
export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
eval "$(starship init zsh)"

# ------------------------------------------------------
# PATH
# ------------------------------------------------------
export PATH="$HOME/.local/bin:$PATH"
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# ------------------------------------------------------
# Fzf + Zoxide
# ------------------------------------------------------
eval "$(fzf --zsh)"
eval "$(zoxide init --cmd cd zsh)"

# ------------------------------------------------------
# History
# ------------------------------------------------------
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
setopt appendhistory sharehistory hist_ignore_space hist_ignore_dups hist_find_no_dups hist_save_no_dups hist_ignore_all_dups

# ------------------------------------------------------
# Keybindings
# ------------------------------------------------------
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward
bindkey '^[w' kill-region

# ------------------------------------------------------
# Aliases
# ------------------------------------------------------
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias -- -='cd -'

alias stock='cd ~/Desktop/Stockery'
alias rez='source ~/.zshrc'

alias ls='eza -lh -a --icons --no-user --group-directories-first'
alias ll='eza -lh --icons --no-user --group-directories-first'
alias la='eza -lha --icons --no-user --group-directories-first'
alias lt='eza --tree --level=2 --icons'

alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gp='git push'
alias gpl='git pull'
alias gco='git checkout'
alias gb='git branch'
alias gl='git log --oneline --graph --decorate'
alias gd='git diff'

alias dps='docker ps'
alias di='docker images'
alias dstop='docker stop $(docker ps -q)'
alias drm='docker rm $(docker ps -a -q)'

alias vim='nvim'
alias z="zed"
alias code="zed"

alias c='clear'
alias cat="bat"
alias fedit='zed $(fzf -m --preview="bat --color=always {}")'
alias zui='zoxide query -i'

alias update='sudo dnf update'
alias upgrade='sudo dnf upgrade'

alias fdv='fd --type f --hidden --exclude .git | fzf-tmux -p --reverse | xargs nvim'

# ------------------------------------------------------
# Theme switcher wrapper
# ------------------------------------------------------
switch-theme() {
  source "$HOME/.config/zsh/themes.zsh" --switch "$1"
}

