#!/usr/bin/env bash

set -e

echo "==> Detecting Linux distribution..."

if [ -f /etc/debian_version ]; then
    echo "Debian/Ubuntu detected."
    sudo apt update
    sudo apt install -y zoxide

elif [ -f /etc/fedora-release ]; then
    echo "Fedora detected."
    sudo dnf install -y zoxide

elif [ -f /etc/arch-release ]; then
    echo "Arch Linux detected."
    sudo pacman -Sy --noconfirm zoxide

elif grep -qi suse /etc/os-release 2>/dev/null; then
    echo "openSUSE detected."
    sudo zypper install -y zoxide

else
    echo "Unsupported distro — install zoxide manually:"
    echo "https://github.com/ajeetdsouza/zoxide#installation"
    exit 1
fi

echo "==> zoxide installation complete!"
echo "Run: zoxide --version"
