#!/usr/bin/env bash

set -e

REPO_URL="https://github.com/eza-community/eza.git"

echo "==> Checking for Rust toolchain..."
if ! command -v cargo &>/dev/null; then
  echo "Rust not found! Installing Rust..."
  curl --proto '=https' --tlsv1.3 https://sh.rustup.rs -sSf | sh -s -- -y
  source "$HOME/.cargo/env"
else
  echo "Rust is installed."
fi

echo "==> Cloning eza repository..."
mkdir -p ~/temp
cd ~/temp
rm -rf eza
git clone "$REPO_URL"
cd eza

echo "==> Building and installing eza..."
cargo install --path .

echo "==> Installing Zsh completions..."
if [ -f completions/zsh/_eza ]; then
  sudo mkdir -p /usr/share/zsh/site-functions
  sudo cp completions/zsh/_eza /usr/share/zsh/site-functions/
  echo "-> Zsh completions installed."
else
  echo "-> Skipped: completions/zsh/_eza not found!"
fi

echo "==> Installing man pages..."
if [ -f man/eza.1 ]; then
  sudo mkdir -p /usr/local/share/man/man1
  sudo cp man/eza.1 /usr/local/share/man/man1/
  sudo mandb >/dev/null 2>&1 || true
  echo "-> Man page installed."
else
  echo "-> Skipped: man/eza.1 not found!"
fi

echo "==> eza installation finished!"
echo "Binary is located in: $HOME/.cargo/bin/eza"
echo "Add it to PATH manually if needed."
