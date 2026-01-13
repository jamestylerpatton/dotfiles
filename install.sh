#!/bin/bash

set -e

echo "Starting Arch Linux dotfiles installation..."

# install base-devel
echo "Installing base-devel and git..."
sudo pacman -S --needed --noconfirm base-devel git

# Initial installs (required)
echo "Installing core Hyprland components..."
sudo pacman -S --noconfirm hyprpolkitagent wl-clipboard hyprpaper waybar

# Install paru
echo "Installing paru AUR helper..."
if ! command -v paru &> /dev/null; then
    git clone https://aur.archlinux.org/paru.git ~/paru
    pushd ~/paru
    makepkg -si --noconfirm
    popd
    rm -rf ~/paru
    echo "Paru installed successfully"
else
    echo "Paru already installed, skipping..."
fi

# TODO: notification package - mako?

# Semi-required
echo "Installing additional Hyprland tools..."
paru -S --noconfirm --needed hyprlock hypridle rofi-wayland

# Fonts
echo "Installing fonts..."
paru -S --noconfirm ttf-font-awesome ttf-nerd-fonts-symbols nerd-fonts ttf-fira-code ttf-jetbrains-mono-nerd

# Others - apps and dev
echo "Installing applications and development tools..."
paru -S --noconfirm --needed ghostty btop yazi chromium firefox tldr fzf node npm lazygit github-cli neovim zsh

# Rust
echo "Installing rust..."
paru -S --noconfirm rustup
if command -v rustup &> /dev/null; then
    rustup default stable
    rustup component add rust-analyzer
fi

# Install oh-my-zsh
echo "Installing oh-my-zsh..."
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
    echo "oh-my-zsh installed successfully"
else
    echo "oh-my-zsh already installed, skipping..."
fi

# Change default shell to zsh
echo "Changing default shell to zsh..."
if [ "$SHELL" != "$(which zsh)" ]; then
    read -p "Change default shell to zsh? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        chsh -s $(which zsh)
        echo "Default shell changed to zsh. Please log out and back in for changes to take effect."
    fi
else
    echo "Default shell is already zsh"
fi

# TODO: 1pass, zed, figma, postman, spotify, notion, notion calendar, harvest

# TODO: theme - catppuccin
# TODO: set wallpaper
# TODO: create config files - copy to .config directory

