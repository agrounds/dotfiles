#!/usr/bin/env zsh

source "$(dirname "$0")/functions.zsh"

createdir "$HOME/bin"
for f in bin/*; do
  safecopy "$f" "$HOME/$f"
done

createdir "$HOME/.config"
safecopy .config/starship.toml "$HOME/.config/starship.toml"

createdir "$HOME/.config/mise"
safecopy .config/mise/config.copy.toml "$HOME/.config/mise/config.toml"

safecopy .gitconfig "$HOME/.gitconfig"
safecopy .gitignore_global "$HOME/.gitignore_global"

createdir "$HOME/.config/jj"
safecopy .config/jj/config.toml "$HOME/.config/jj/config.toml"

safecopy .vimrc "$HOME/.vimrc"
createdir "$HOME/.vim/pack/tpope/start"
safeclone git@github.com:tpope/vim-sensible.git "$HOME/.vim/pack/tpope/start/vim-sensible"

safecopy -R .config/nvim "$HOME/.config/nvim"
