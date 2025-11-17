#!/usr/bin/env bash

set -e

DOTFILES="$HOME/dotfiles/theme"
ZSH_ROOT="$HOME/dotfiles/zsh/.config/zsh/themes.d"
KITTY_ROOT="$HOME/dotfiles/kitty/.config/kitty"

echo "Enter theme name:"
read -r NAME

echo "Paste color definitions, then press CTRL+D:"
COLORS=$(cat)

# Extract minimal required fields
FG=$(echo "$COLORS" | awk '/^foreground/{print $2}')
BG=$(echo "$COLORS" | awk '/^background/{print $2}')
BLUE=$(echo "$COLORS" | awk '/^color4/{print $2}')
CYAN=$(echo "$COLORS" | awk '/^color6/{print $2}')
CURSOR=$(echo "$COLORS" | awk '/^cursor /{print $2}')

if [[ -z "$FG" || -z "$BG" ]]; then
  echo "❌ Error: foreground/background missing"
  exit 1
fi

THEME_ROOT="$DOTFILES/$NAME"
# mkdir -p "$THEME_ROOT/kitty"
# mkdir -p "$ZSHROOT/zsh/themes"
# mkdir -p "$THEME_ROOT/starship"
mkdir -p "$THEME_ROOT/bat"

# ----------------------------------------
# 1) Kitty theme
# ----------------------------------------
echo "$COLORS" >"$KITTY_ROOT/$NAME.conf"
echo "✓ Kitty theme generated"

# ----------------------------------------
# 2) ZSH theme block
# --------------------16:19--------------------
cat <<EOF >"$ZSH_ROOT/$NAME.zsh"
# Auto-generated theme: $NAME

export FZF_DEFAULT_OPTS="--color=bg+:$BG,bg:$BG,fg:$FG,border:$FG,spinner:$BLUE,pointer:$BLUE,hl:$CYAN,hl+:$CYAN"
export BAT_THEME="$NAME"

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=$FG"

export THEME_CURSOR="$CURSOR"
EOF

echo "✓ ZSH theme generated"

# ----------------------------------------
# 3) Starship palette
# ----------------------------------------
STARSHIP_MAIN="$HOME/dotfiles/starship/.config/starship/starship.toml"

# Ensure file exists
mkdir -p "$HOME/dotfiles/starship/.config/starship"
touch "$STARSHIP_MAIN"

# Remove old palette block if present
sed -i "/\\[palettes\\.$NAME\\]/,/^$/d" "$STARSHIP_MAIN"

# Append theme palette
cat <<EOF >>"$STARSHIP_MAIN"

[palettes.$NAME]
primary     = "$BLUE"
secondary   = "$CYAN"
accent      = "$CYAN"
error       = "$BLUE"
warning     = "$CYAN"
success     = "$BLUE"
info        = "$CYAN"
foreground  = "$FG"
muted       = "$FG"
background  = "$BG"
cursor      = "$CURSOR"

EOF

echo "✓ Starship palette updated in: $STARSHIP_MAIN"

# ----------------------------------------
# 4) BAT .tmTheme
# ----------------------------------------
BAT_FILE="$THEME_ROOT/bat/$NAME.tmTheme"

cat <<EOF >"$BAT_FILE"
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>name</key>
    <string>$NAME</string>

    <key>settings</key>
    <array>
        <dict>
            <key>settings</key>
            <dict>
                <key>foreground</key><string>$FG</string>
                <key>background</key><string>$BG</string>
                <key>caret</key><string>$CURSOR</string>
            </dict>
        </dict>
    </array>
</dict>
</plist>
EOF

echo "✓ BAT tmTheme generated"

# ----------------------------------------
# SUMMARY
# ----------------------------------------
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🎨 Theme '$NAME' generated!"
echo "📂 Location: $THEME_ROOT"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Next steps:"
echo "cd ~/dotfiles && stow theme/$NAME"
echo "Then:"
echo "switch-theme $NAME"
echo "rez"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
