#!/usr/bin/env bash

set -e

echo "==> Detecting Linux distribution..."

if [ -f /etc/debian_version ]; then
    echo "Debian/Ubuntu detected."
    sudo apt update
    # NOTE: package is named 'batcat' on Debian/Ubuntu
    sudo apt install -y bat
    echo "Note: On Debian/Ubuntu, the binary is 'batcat' instead of 'bat'."
    echo "You may create your own alias if needed."

elif [ -f /etc/fedora-release ]; then
    echo "Fedora detected."
    sudo dnf install -y bat

elif [ -f /etc/arch-release ]; then
    echo "Arch Linux detected."
    sudo pacman -Sy --noconfirm bat

elif grep -qi suse /etc/os-release 2>/dev/null; then
    echo "openSUSE detected."
    sudo zypper install -y bat

else
    echo "Unsupported distro — install bat manually:"
    echo "https://github.com/sharkdp/bat#installation"
    exit 1
fi

echo "==> bat installation complete!"
echo "Run: bat --version  (or batcat --version for Ubuntu)"
