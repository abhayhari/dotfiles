#!/usr/bin/env bash
# Install dev tools with Homebrew and oh-my-zsh. Requires Homebrew on PATH.
set -euo pipefail

brew install neovim git git-delta gh go gopls ripgrep fd fzf bat glow tree tmux tree-sitter-cli leaf-markdown-viewer yazi

sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended

git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"

git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions

# Symlinks
# zsh
ln -sfn ~/projects/dotfiles/shell/.zshrc ~/.zshrc

# neovim
ln -sfn ~/projects/dotfiles/nvim/init.lua ~/.config/nvim/init.lua

# tmux
ln -sfn ~/projects/dotfiles/tmux/.tmux.conf ~/.tmux.conf

# git
ln -sfn ~/projects/dotfiles/git/.gitconfig ~/.gitconfig
