#!/bin/zsh

echo "--- BREW UPDATE ---"
brew update
echo "--- BREW UPGRADE ---"
brew upgrade

echo "--- GH EXTENSION UPGRADE ---"
gh extension upgrade --all

echo "--- DOTFILES SUBMODULES UPDATE ---"
git -C "${XDG_CONFIG_HOME:-$HOME/.config}" submodule update --init --remote --depth 1
echo "Review and commit the submodule changes in the dotfiles repo"

echo "--- NVIM LAZY SYNC ---"
nvim --headless "+Lazy! sync" +qa

echo "--- CLAUDE CODE SETTINGS ---"
"$XDG_CONFIG_HOME/claude/apply.sh"

echo "--- MACOS UPGRADE ---"
sudo softwareupdate -ia --restart
