#!/usr/bin/env bash

set -e

# Color codes for better output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Arrays to track installations
declare -a TOOLS=()
declare -a SUCCESSFUL=()
declare -a FAILED=()

# Logging functions
log_info() {
  echo -e "${BLUE}==>${NC} $1"
}

log_success() {
  echo -e "${GREEN}✓${NC} $1"
}

log_warning() {
  echo -e "${YELLOW}⚠${NC} $1"
}

log_error() {
  echo -e "${RED}✗${NC} $1"
}

# Detect Linux distribution
detect_distro() {
  if [ -f /etc/debian_version ]; then
    echo "debian"
  elif [ -f /etc/fedora-release ]; then
    echo "fedora"
  elif [ -f /etc/arch-release ]; then
    echo "arch"
  elif grep -qi suse /etc/os-release 2>/dev/null; then
    echo "suse"
  else
    echo "unknown"
  fi
}

# Register a tool for tracking
register_tool() {
  TOOLS+=("$1")
}

# Mark tool as successful
mark_success() {
  SUCCESSFUL+=("$1")
}

# Mark tool as failed
mark_failed() {
  FAILED+=("$1")
}

# Install bat
install_bat() {
  local tool="bat"
  register_tool "$tool"
  log_info "Installing $tool..."

  case $DISTRO in
  debian)
    sudo apt update
    sudo apt install -y bat
    log_warning "On Debian/Ubuntu, the binary is 'batcat' instead of 'bat'"
    ;;
  fedora)
    sudo dnf install -y bat
    ;;
  arch)
    sudo pacman -Sy --noconfirm bat
    ;;
  suse)
    sudo zypper install -y bat
    ;;
  *)
    log_error "Unsupported distro for $tool"
    mark_failed "$tool"
    return 1
    ;;
  esac

  log_success "$tool installed successfully"
  mark_success "$tool"
}

# Install fd
install_fd() {
  local tool="fd"
  register_tool "$tool"
  log_info "Installing $tool..."

  case $DISTRO in
  debian)
    sudo apt update
    sudo apt install -y fd-find
    log_warning "On Debian/Ubuntu, the binary is named 'fdfind'"
    ;;
  fedora)
    sudo dnf install -y fd-find
    ;;
  arch)
    sudo pacman -Sy --noconfirm fd
    ;;
  suse)
    sudo zypper install -y fd
    ;;
  *)
    log_error "Unsupported distro for $tool"
    mark_failed "$tool"
    return 1
    ;;
  esac

  log_success "$tool installed successfully"
  mark_success "$tool"
}

# Install fzf
install_fzf() {
  local tool="fzf"
  register_tool "$tool"
  log_info "Installing $tool..."

  case $DISTRO in
  debian)
    sudo apt update
    sudo apt install -y fzf
    ;;
  fedora)
    sudo dnf install -y fzf
    ;;
  arch)
    sudo pacman -Sy --noconfirm fzf
    ;;
  suse)
    sudo zypper install -y fzf
    ;;
  *)
    log_error "Unsupported distro for $tool"
    mark_failed "$tool"
    return 1
    ;;
  esac

  log_success "$tool installed successfully"
  mark_success "$tool"
}

# Install stow
install_stow() {
  local tool="stow"
  register_tool "$tool"
  log_info "Installing $tool..."

  case $DISTRO in
  debian)
    sudo apt update
    sudo apt install -y stow
    ;;
  fedora)
    sudo dnf install -y stow
    ;;
  arch)
    sudo pacman -Sy --noconfirm stow
    ;;
  suse)
    sudo zypper install -y stow
    ;;
  *)
    log_error "Unsupported distro for $tool"
    mark_failed "$tool"
    return 1
    ;;
  esac

  log_success "$tool installed successfully"
  mark_success "$tool"
}

# Install eza
install_eza() {
  local tool="eza"
  register_tool "$tool"
  log_info "Installing $tool..."

  # Check for Rust toolchain
  if ! command -v cargo &>/dev/null; then
    log_info "Rust not found! Installing Rust..."
    curl --proto '=https' --tlsv1.3 https://sh.rustup.rs -sSf | sh -s -- -y
    source "$HOME/.cargo/env"
    log_success "Rust installed"
  else
    log_info "Rust is already installed"
  fi

  # Clone and build eza
  log_info "Cloning eza repository..."
  mkdir -p ~/temp
  cd ~/temp
  rm -rf eza
  git clone https://github.com/eza-community/eza.git
  cd eza

  log_info "Building eza (this may take a few minutes)..."
  cargo install --path .

  # Install completions
  if [ -f completions/zsh/_eza ]; then
    sudo mkdir -p /usr/share/zsh/site-functions
    sudo cp completions/zsh/_eza /usr/share/zsh/site-functions/
    log_success "Zsh completions installed"
  fi

  # Install man pages
  if [ -f man/eza.1 ]; then
    sudo mkdir -p /usr/local/share/man/man1
    sudo cp man/eza.1 /usr/local/share/man/man1/
    sudo mandb >/dev/null 2>&1 || true
    log_success "Man page installed"
  fi

  cd ~
  log_success "$tool installed successfully at $HOME/.cargo/bin/eza"
  mark_success "$tool"
}

# Install ripgrep
install_ripgrep() {
  local tool="ripgrep"
  register_tool "$tool"
  log_info "Installing $tool..."

  case $DISTRO in
  debian)
    sudo apt update
    sudo apt install -y ripgrep
    ;;
  fedora)
    sudo dnf install -y ripgrep
    ;;
  arch)
    sudo pacman -Sy --noconfirm ripgrep
    ;;
  suse)
    sudo zypper install -y ripgrep
    ;;
  *)
    log_error "Unsupported distro for $tool"
    mark_failed "$tool"
    return 1
    ;;
  esac

  log_success "$tool installed successfully"
  mark_success "$tool"
}

# Install zoxide
install_zoxide() {
  local tool="zoxide"
  register_tool "$tool"
  log_info "Installing $tool..."

  case $DISTRO in
  debian)
    # Using binary install for Debian/Ubuntu as package might be outdated
    curl -sS https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | bash
    ;;
  fedora)
    sudo dnf install -y zoxide
    ;;
  arch)
    sudo pacman -Sy --noconfirm zoxide
    ;;
  suse)
    sudo zypper install -y zoxide
    ;;
  *)
    log_error "Unsupported distro for $tool"
    mark_failed "$tool"
    return 1
    ;;
  esac

  log_success "$tool installed successfully"
  log_info "Add to your shell config: eval \"\$(zoxide init bash)\" or eval \"\$(zoxide init zsh)\""
  mark_success "$tool"
}

# Install lazygit
install_lazygit() {
  local tool="lazygit"
  register_tool "$tool"
  log_info "Installing $tool..."

  case $DISTRO in
  debian | fedora | suse)
    # Use binary installation for most distros
    LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" | grep -Po '"tag_name": "v\K[^"]*')
    curl -Lo lazygit.tar.gz "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
    tar xf lazygit.tar.gz lazygit
    sudo install lazygit /usr/local/bin
    rm lazygit lazygit.tar.gz
    ;;
  arch)
    sudo pacman -Sy --noconfirm lazygit
    ;;
  *)
    log_error "Unsupported distro for $tool"
    mark_failed "$tool"
    return 1
    ;;
  esac

  log_success "$tool installed successfully"
  mark_success "$tool"
}

# Install lazydocker
install_lazydocker() {
  local tool="lazydocker"
  register_tool "$tool"
  log_info "Installing $tool..."

  case $DISTRO in
  debian | fedora | suse)
    # Use binary installation
    curl https://raw.githubusercontent.com/jesseduffield/lazydocker/master/scripts/install_update_linux.sh | bash
    ;;
  arch)
    # Install from AUR helper if available, otherwise binary
    if command -v yay &>/dev/null; then
      yay -S --noconfirm lazydocker
    elif command -v paru &>/dev/null; then
      paru -S --noconfirm lazydocker
    else
      curl https://raw.githubusercontent.com/jesseduffield/lazydocker/master/scripts/install_update_linux.sh | bash
    fi
    ;;
  *)
    log_error "Unsupported distro for $tool"
    mark_failed "$tool"
    return 1
    ;;
  esac

  log_success "$tool installed successfully"
  mark_success "$tool"
}

# Install starship
install_starship() {
  local tool="starship"
  register_tool "$tool"
  log_info "Installing $tool..."

  # Starship has a universal installer
  curl -sS https://starship.rs/install.sh | sh -s -- -y

  log_success "$tool installed successfully"
  log_info "Add to your shell config: eval \"\$(starship init bash)\" or eval \"\$(starship init zsh)\""
  mark_success "$tool"
}

# Print summary
print_summary() {
  echo ""
  echo "╔════════════════════════════════════════╗"
  echo "║  Installation Summary                  ║"
  echo "╚════════════════════════════════════════╝"
  echo ""

  if [ ${#FAILED[@]} -eq 0 ]; then
    log_success "All tools installed successfully! (${#SUCCESSFUL[@]}/${#TOOLS[@]})"
  else
    log_warning "Installed: ${#SUCCESSFUL[@]}/${#TOOLS[@]} tools"
    log_error "Failed: ${FAILED[*]}"
  fi

  echo ""
  log_info "Verification commands:"

  # Dynamically generate verification commands
  for tool in "${SUCCESSFUL[@]}"; do
    case $tool in
    bat)
      if [ "$DISTRO" = "debian" ]; then
        echo "  • batcat --version"
      else
        echo "  • bat --version"
      fi
      ;;
    fd)
      if [ "$DISTRO" = "debian" ]; then
        echo "  • fdfind --version"
      else
        echo "  • fd --version"
      fi
      ;;
    ripgrep)
      echo "  • rg --version"
      ;;
    *)
      echo "  • $tool --version"
      ;;
    esac
  done

  echo ""

  # Special notes
  if [[ " ${SUCCESSFUL[@]} " =~ " bat " ]] || [[ " ${SUCCESSFUL[@]} " =~ " fd " ]]; then
    if [ "$DISTRO" = "debian" ]; then
      log_info "Ubuntu/Debian aliases (add to your shell config):"
      [[ " ${SUCCESSFUL[@]} " =~ " bat " ]] && echo "  alias bat='batcat'"
      [[ " ${SUCCESSFUL[@]} " =~ " fd " ]] && echo "  alias fd='fdfind'"
      echo ""
    fi
  fi

  if [[ " ${SUCCESSFUL[@]} " =~ " zoxide " ]]; then
    log_info "Enable zoxide (add to your shell config):"
    echo "  eval \"\$(zoxide init bash)\"  # for bash"
    echo "  eval \"\$(zoxide init zsh)\"   # for zsh"
    echo ""
  fi

  if [[ " ${SUCCESSFUL[@]} " =~ " starship " ]]; then
    log_info "Enable starship prompt (add to your shell config):"
    echo "  eval \"\$(starship init bash)\"  # for bash"
    echo "  eval \"\$(starship init zsh)\"   # for zsh"
    echo ""
  fi

  if [[ " ${SUCCESSFUL[@]} " =~ " eza " ]]; then
    log_warning "Make sure $HOME/.cargo/bin is in your PATH for eza"
    echo ""
  fi
}

# Main installation process
main() {
  echo ""
  echo "╔════════════════════════════════════════╗"
  echo "║  Modern CLI Tools Installer            ║"
  echo "╚════════════════════════════════════════╝"
  echo ""

  log_info "Detecting Linux distribution..."
  DISTRO=$(detect_distro)

  case $DISTRO in
  debian)
    log_info "Distribution: Debian/Ubuntu"
    ;;
  fedora)
    log_info "Distribution: Fedora"
    ;;
  arch)
    log_info "Distribution: Arch Linux"
    ;;
  suse)
    log_info "Distribution: openSUSE"
    ;;
  unknown)
    log_error "Unsupported distribution detected!"
    exit 1
    ;;
  esac

  echo ""

  # Install each tool
  install_bat || true
  echo ""

  install_fd || true
  echo ""

  install_fzf || true
  echo ""

  install_stow || true
  echo ""

  install_eza || true
  echo ""

  install_ripgrep || true
  echo ""

  install_zoxide || true
  echo ""

  install_lazygit || true
  echo ""

  install_lazydocker || true
  echo ""

  install_starship || true
  echo ""

  # Print summary
  print_summary
}

# Run main function
main
