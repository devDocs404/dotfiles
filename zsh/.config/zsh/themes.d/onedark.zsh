
# Auto-loaded theme: onedark

if [[ "$THEME" == "onedark" ]]; then
  # FZF Colors
  export FZF_DEFAULT_OPTS="--color=bg+:#3e4451,bg:#282c34,spinner:#61afef,hl:#56b6c2 \
--color=fg:#abb2bf,header:#98c379,info:#e5c07b,pointer:#61afef \
--color=marker:#98c379,fg+:#abb2bf,prompt:#c678dd,hl+:#56b6c2 \
--color=border:#5c6370,gutter:#282c34"

  # Bat theme
  export BAT_THEME="OneHalfDark"

  # Autosuggestions
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#4b5263'

  # Cursor (optional)
  export THEME_CURSOR="#ffffff"
fi
