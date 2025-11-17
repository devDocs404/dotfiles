#!/usr/bin/env bash

set -e

echo "==> Detecting Linux distribution..."

if [ -f /etc/debian_version ]; then
    echo "Debian/Ubuntu detected."
    sudo apt update
    sudo apt install -y stow

elif [ -f /etc/fedora-release ]; then
    echo "Fedora detected."
    sudo dnf install -y stow

elif [ -f /etc/arch-release ]; then
    echo "Arch Linux detected."
    sudo pacman -Sy --noconfirm stow

elif [ -f /etc/SuSE-release ] || [ -f /etc/os-release ] && grep -qi suse /etc/os-release; then
    echo "openSUSE detected."
    sudo zypper install -y stow

else
    echo "Unsupported distribution!"
    echo "Install manually: https://www.gnu.org/software/stow/"
    exit 1
fi

echo "==> Stow installation complete!"
echo "Run 'stow --version' to verify."
