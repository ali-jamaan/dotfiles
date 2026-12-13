#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link_item() {
  local src="$1"
  local dest="$2"

  mkdir -p "$(dirname "$dest")"

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "Already linked: $dest -> $src"
    return
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    local backup="${dest}.bak.$(date +%Y%m%d%H%M%S)"
    echo "Backing up existing $dest -> $backup"
    mv "$dest" "$backup"
  fi

  ln -s "$src" "$dest"
  echo "Linked: $dest -> $src"
}

install_vim() {
  echo "Installing Vim configuration..."
  mkdir -p "$HOME/.vim"
  link_item "$DOTFILES_DIR/vim/.vimrc" "$HOME/.vimrc"
  link_item "$DOTFILES_DIR/vim/.vim/autoload" "$HOME/.vim/autoload"
  link_item "$DOTFILES_DIR/vim/.vim/config" "$HOME/.vim/config"
  echo "Done! Open vim and run :PlugInstall (or run: vim +PlugInstall +qall)."
}

usage() {
  echo "Usage: $0 [app ...]"
  echo "Available apps: vim"
  echo "Run with no arguments to install all apps."
}

if [ "$#" -eq 0 ]; then
  install_vim
else
  for app in "$@"; do
    case "$app" in
      vim) install_vim ;;
      -h|--help) usage; exit 0 ;;
      *) echo "Unknown app: $app" >&2; usage; exit 1 ;;
    esac
  done
fi
