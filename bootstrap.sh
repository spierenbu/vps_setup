#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$HOME/dotfiles"

# 1. Install packages (Debian/Ubuntu)
sudo apt update
sudo apt install -y vim zsh git curl tmux \
  zsh-autosuggestions zsh-syntax-highlighting

# 2. Link configs into place (-f replaces existing files)
ln -sf "$DOTFILES/vimrc" "$HOME/.vimrc"
ln -sf "$DOTFILES/zshrc" "$HOME/.zshrc"
mkdir -p "$HOME/.vim/undo"

# 3. Make zsh the login shell
sudo chsh -s "$(command -v zsh)" "$USER"

echo "Done. Log out and back in."
