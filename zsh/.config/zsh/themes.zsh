#!/usr/bin/env zsh

# -------------------------------------
# Directories
# -------------------------------------
THEMES_DIR="$HOME/.config/zsh/themes.d"
STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
KITTY_DIR="$HOME/.config/kitty"
THEME_STATE="$HOME/.zsh_theme_state"

# -------------------------------------
# Auto-detect all theme names (strip paths + .zsh)
# -------------------------------------
AVAILABLE_THEMES=(${THEMES_DIR}/*.zsh(N))
AVAILABLE_THEMES=("${AVAILABLE_THEMES[@]##*/}")
AVAILABLE_THEMES=("${AVAILABLE_THEMES[@]%.zsh}")

# Current theme from state
THEME="${TERMINAL_THEME:-onedark}"

# -------------------------------------
# Helper: print available themes
# -------------------------------------
print_themes() {
  echo "Available themes: ${AVAILABLE_THEMES[*]}"
}

# -------------------------------------
# Theme switch mode
# -------------------------------------
if [[ "$1" == "--switch" ]]; then
  NEW_THEME="$2"

  if [[ -z "$NEW_THEME" ]]; then
    echo "Error: No theme name provided."
    print_themes
    return 1
  fi

  # Validate
  if [[ ! " ${AVAILABLE_THEMES[*]} " =~ " ${NEW_THEME} " ]]; then
    echo "Error: Invalid theme '${NEW_THEME}'"
    print_themes
    return 1
  fi

  # -------------------------------------------------------
  # Update theme state (stow-safe, writes real local file)
  # -------------------------------------------------------
  echo "TERMINAL_THEME=${NEW_THEME}" > "$THEME_STATE"
  export TERMINAL_THEME="${NEW_THEME}"
  THEME="${NEW_THEME}"
  
  # -------------------------------------------------------
  # Update Starship palette
  # -------------------------------------------------------
  if [[ -f "$STARSHIP_CONFIG" ]]; then
    sed -i "s/^palette = .*/palette = \"${NEW_THEME}\"/" "$STARSHIP_CONFIG"
  fi

  # -------------------------------------------------------
  # Update Kitty theme (safe with stow — modify file content)
  # -------------------------------------------------------
  if [[ -f "$KITTY_DIR/${NEW_THEME}.conf" ]]; then
  # Update the include file (stow safe)
    echo "include ${NEW_THEME}.conf" > "$KITTY_DIR/current-theme.conf"
    # Live theme reload (no restart required)
    kitty @ set-colors --configured "$KITTY_DIR/${NEW_THEME}.conf" >/dev/null 2>&1
  fi

  echo "Theme switched to '${NEW_THEME}'. Run 'rez' to reload."
  # ----------------------------------------------------
  # Reload only current Zsh session (NOT .zshrc infinite loop)
  # ----------------------------------------------------
  exec zsh
  return 0
fi

# -------------------------------------
# Theme Definitions Loader
# -------------------------------------
if [[ -d "$THEMES_DIR" ]]; then
  for f in "$THEMES_DIR"/*.zsh(N); do
    [[ -f "$f" ]] && source "$f"
  done
fi

