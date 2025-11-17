#!/usr/bin/env bash

set -e

echo "==> Detecting Linux distribution..."

if [ -f /etc/debian_version ]; then
    echo "Debian/Ubuntu detected."
    sudo apt update
    sudo apt install -y fzf

elif [ -f /etc/fedora-release ]; then
    echo "Fedora detected."
    sudo dnf install -y fzf

elif [ -f /etc/arch-release ]; then
    echo "Arch Linux detected."
    sudo pacman -Sy --noconfirm fzf

elif grep -qi suse /etc/os-release 2>/dev/null; then
    echo "openSUSE detected."
    sudo zypper install -y fzf

else
    echo "Unsupported distro — install manually."
    exit 1
fi

echo "==> fzf installation complete!"
echo "Run: fzf --version"
