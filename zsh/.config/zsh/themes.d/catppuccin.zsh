# Auto-loaded theme: catppuccin

if [[ "$THEME" == "catppuccin" ]]; then
  # FZF Colors
  export FZF_DEFAULT_OPTS="--color=bg+:#ccd0da,bg:#eff1f5,spinner:#dc8a78,hl:#d20f39 \
--color=fg:#4c4f69,header:#d20f39,info:#04a5e5,pointer:#dc8a78 \
--color=marker:#dc8a78,fg+:#4c4f69,prompt:#8839ef,hl+:#d20f39 \
--color=border:#6c6f85,gutter:#eff1f5"

  # Bat theme
  export BAT_THEME="Catppuccin Latte"

  # Autosuggestions
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#9ca0b0'

  # Cursor
  export THEME_CURSOR="#4c4f69"
fi

