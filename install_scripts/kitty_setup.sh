#!/bin/bash

# ------------------------------------------------------
# Kitty Terminal Configuration Setup Script
# Run this to set up your Kitty terminal with themes
# ------------------------------------------------------

set -e

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Kitty Terminal Configuration Setup"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

KITTY_DIR="$HOME/.config/kitty"

# Create Kitty config directory if it doesn't exist
if [ ! -d "$KITTY_DIR" ]; then
  echo "📁 Creating Kitty config directory..."
  mkdir -p "$KITTY_DIR"
else
  echo "✓ Kitty config directory exists"
fi

# Backup existing config if it exists
if [ -f "$KITTY_DIR/kitty.conf" ]; then
  echo "📦 Backing up existing kitty.conf..."
  cp "$KITTY_DIR/kitty.conf" "$KITTY_DIR/kitty.conf.backup.$(date +%Y%m%d_%H%M%S)"
fi

# Create main kitty.conf
echo "📝 Creating main kitty.conf..."
cat >"$KITTY_DIR/kitty.conf" <<'EOF'
# ------------------------------------------------------
# Kitty Terminal Configuration
# ~/.config/kitty/kitty.conf
# ------------------------------------------------------

# ------------------------------------------------------
# Font Configuration
# ------------------------------------------------------
font_family      JetBrainsMono Nerd Font
bold_font        JetBrainsMono Nerd Font Bold
italic_font      JetBrainsMono Nerd Font Italic
bold_italic_font JetBrainsMono Nerd Font Bold Italic

font_size 12.0

# Adjust line height for better readability
adjust_line_height  0
adjust_column_width 0

# Disable ligatures on cursor
disable_ligatures cursor

# ------------------------------------------------------
# Cursor Configuration
# ------------------------------------------------------
cursor_shape block
cursor_blink_interval 0
cursor_stop_blinking_after 0

# ------------------------------------------------------
# Scrollback
# ------------------------------------------------------
scrollback_lines 10000
scrollback_pager less --chop-long-lines --RAW-CONTROL-CHARS +INPUT_LINE_NUMBER

# ------------------------------------------------------
# Mouse
# ------------------------------------------------------
mouse_hide_wait 3.0
url_color #61afef
url_style curly
open_url_with default
detect_urls yes
copy_on_select yes

# ------------------------------------------------------
# Performance
# ------------------------------------------------------
repaint_delay 10
input_delay 3
sync_to_monitor yes

# ------------------------------------------------------
# Window Layout
# ------------------------------------------------------
remember_window_size  yes
initial_window_width  1200
initial_window_height 800

window_padding_width 8
window_margin_width 0

# Tab bar
tab_bar_edge top
tab_bar_margin_width 0.0
tab_bar_style powerline
tab_powerline_style slanted
tab_title_template "{index}: {title}"

# ------------------------------------------------------
# Bell
# ------------------------------------------------------
enable_audio_bell no
visual_bell_duration 0.0

# ------------------------------------------------------
# Advanced
# ------------------------------------------------------
shell zsh
editor nvim
allow_remote_control yes
listen_on unix:/tmp/kitty

# Clipboard
clipboard_control write-clipboard write-primary read-clipboard read-primary

# ------------------------------------------------------
# Keyboard Shortcuts
# ------------------------------------------------------
# Clipboard
map ctrl+shift+c copy_to_clipboard
map ctrl+shift+v paste_from_clipboard

# Window management
map ctrl+shift+enter new_window
map ctrl+shift+w close_window
map ctrl+shift+n new_os_window
map ctrl+shift+] next_window
map ctrl+shift+[ previous_window

# Tab management
map ctrl+shift+t new_tab
map ctrl+shift+q close_tab
map ctrl+shift+right next_tab
map ctrl+shift+left previous_tab
map ctrl+shift+. move_tab_forward
map ctrl+shift+, move_tab_backward

# Font size
map ctrl+shift+equal change_font_size all +1.0
map ctrl+shift+minus change_font_size all -1.0
map ctrl+shift+0 change_font_size all 0

# Scrolling
map ctrl+shift+up scroll_line_up
map ctrl+shift+down scroll_line_down
map ctrl+shift+page_up scroll_page_up
map ctrl+shift+page_down scroll_page_down
map ctrl+shift+home scroll_home
map ctrl+shift+end scroll_end

# ------------------------------------------------------
# Theme Configuration (Auto-switched)
# ------------------------------------------------------
include current-theme.conf
EOF

# Create Catppuccin theme
echo "🎨 Creating Catppuccin Latte theme..."
cat >"$KITTY_DIR/catppuccin.conf" <<'EOF'
# Catppuccin Latte Theme
background #eff1f5
foreground #4c4f69
selection_background #bcc0cc
selection_foreground #4c4f69
cursor #dc8a78
cursor_text_color #eff1f5
url_color #1e66f5
active_tab_background #8839ef
active_tab_foreground #eff1f5
inactive_tab_background #ccd0da
inactive_tab_foreground #4c4f69
color0 #5c5f77
color8 #6c6f85
color1 #d20f39
color9 #d20f39
color2 #a6d189
color10 #a6d189
color3 #df8e1d
color11 #df8e1d
color4 #1e66f5
color12 #1e66f5
color5 #8839ef
color13 #8839ef
color6 #179299
color14 #04a5e5
color7 #4c4f69
color15 #4c4f69
EOF

# Create Nord theme
echo "🎨 Creating Nord theme..."
cat >"$KITTY_DIR/nord.conf" <<'EOF'
# Nord Theme
background #2e3440
foreground #d8dee9
selection_background #4c566a
selection_foreground #d8dee9
cursor #d8dee9
cursor_text_color #2e3440
url_color #88c0d0
active_tab_background #88c0d0
active_tab_foreground #2e3440
inactive_tab_background #3b4252
inactive_tab_foreground #d8dee9
color0 #3b4252
color8 #4c566a
color1 #bf616a
color9 #bf616a
color2 #a3be8c
color10 #a3be8c
color3 #ebcb8b
color11 #ebcb8b
color4 #81a1c1
color12 #81a1c1
color5 #b48ead
color13 #b48ead
color6 #88c0d0
color14 #8fbcbb
color7 #e5e9f0
color15 #eceff4
EOF

# Create OneDark theme
echo "🎨 Creating OneDark theme..."
cat >"$KITTY_DIR/onedark.conf" <<'EOF'
# One Dark Theme
background #282c34
foreground #abb2bf
selection_background #3e4451
selection_foreground #abb2bf
cursor #61afef
cursor_text_color #282c34
url_color #61afef
active_tab_background #61afef
active_tab_foreground #282c34
inactive_tab_background #3e4451
inactive_tab_foreground #abb2bf
color0 #282c34
color8 #5c6370
color1 #e06c75
color9 #e06c75
color2 #98c379
color10 #98c379
color3 #e5c07b
color11 #e5c07b
color4 #61afef
color12 #61afef
color5 #c678dd
color13 #c678dd
color6 #56b6c2
color14 #56b6c2
color7 #abb2bf
color15 #abb2bf
EOF

# Create Dracula theme
echo "🎨 Creating Dracula theme..."
cat >"$KITTY_DIR/dracula.conf" <<'EOF'
# Dracula Theme
background #282a36
foreground #f8f8f2
selection_background #44475a
selection_foreground #f8f8f2
cursor #f8f8f2
cursor_text_color #282a36
url_color #8be9fd
active_tab_background #bd93f9
active_tab_foreground #282a36
inactive_tab_background #44475a
inactive_tab_foreground #f8f8f2
color0 #21222c
color8 #6272a4
color1 #ff5555
color9 #ff6e6e
color2 #50fa7b
color10 #69ff94
color3 #f1fa8c
color11 #ffffa5
color4 #bd93f9
color12 #d6acff
color5 #ff79c6
color13 #ff92df
color6 #8be9fd
color14 #a4ffff
color7 #f8f8f2
color15 #ffffff
EOF

# Set the current theme based on TERMINAL_THEME environment variable
CURRENT_THEME="${TERMINAL_THEME:-onedark}"
echo ""
echo "🔗 Setting current theme to: $CURRENT_THEME"
ln -sf "$KITTY_DIR/$CURRENT_THEME.conf" "$KITTY_DIR/current-theme.conf"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✨ Kitty configuration setup complete!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📁 Configuration files created in: $KITTY_DIR"
echo "🎨 Current theme: $CURRENT_THEME"
echo ""
echo "Next steps:"
echo "1. Close and reopen Kitty terminal"
echo "2. Use 'switch-theme <theme>' to change themes"
echo "3. Available themes: catppuccin, nord, onedark, dracula"
echo ""
echo "Note: Make sure you have JetBrainsMono Nerd Font installed!"
echo "Install with: sudo dnf install jetbrains-mono-fonts-all"
echo ""
