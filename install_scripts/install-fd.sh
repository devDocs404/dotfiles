#!/usr/bin/env bash

set -e

echo "==> Detecting Linux distribution..."

if [ -f /etc/debian_version ]; then
    echo "Debian/Ubuntu detected."
    sudo apt update
    sudo apt install -y fd-find
    echo "Note: On Debian/Ubuntu, the binary is named 'fdfind'."
    echo "You may create an alias manually if you want: alias fd=fdfind"

elif [ -f /etc/fedora-release ]; then
    echo "Fedora detected."
    sudo dnf install -y fd-find

elif [ -f /etc/arch-release ]; then
    echo "Arch Linux detected."
    sudo pacman -Sy --noconfirm fd

elif grep -qi suse /etc/os-release 2>/dev/null; then
    echo "openSUSE detected."
    sudo zypper install -y fd

else
    echo "Unsupported distro — install fd manually:"
    echo "https://github.com/sharkdp/fd#installation"
    exit 1
fi

echo "==> fd installation complete!"
echo "Run: fd --version   (or fdfind --version on Ubuntu)"
