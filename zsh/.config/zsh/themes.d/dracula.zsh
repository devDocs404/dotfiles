
# Auto-loaded theme: dracula

if [[ "$THEME" == "dracula" ]]; then
  # FZF Colors
  export FZF_DEFAULT_OPTS="--color=bg+:#44475a,bg:#282a36,spinner:#8be9fd,hl:#50fa7b \
--color=fg:#f8f8f2,header:#50fa7b,info:#f1fa8c,pointer:#ff79c6 \
--color=marker:#50fa7b,fg+:#f8f8f2,prompt:#bd93f9,hl+:#50fa7b \
--color=border:#6272a4,gutter:#282a36"

  # Bat theme
  export BAT_THEME="Dracula"

  # Autosuggestions
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6272a4'

  # Cursor (optional)
  export THEME_CURSOR="#f8f8f2"
fi
