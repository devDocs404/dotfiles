# Auto-loaded theme: nord

if [[ "$THEME" == "nord" ]]; then
  # FZF Colors
  export FZF_DEFAULT_OPTS="--color=bg+:#3b4252,bg:#2e3440,spinner:#81a1c1,hl:#88c0d0 \
--color=fg:#d8dee9,header:#a3be8c,info:#ebcb8b,pointer:#88c0d0 \
--color=marker:#a3be8c,fg+:#eceff4,prompt:#81a1c1,hl+:#8fbcbb \
--color=border:#4c566a,gutter:#2e3440"

  # Bat theme
  export BAT_THEME="Nord"

  # Autosuggestions
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#4c566a'

  # Cursor
  export THEME_CURSOR="#d8dee9"
fi

