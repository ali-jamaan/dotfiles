#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TIMESTAMP="$(date +%Y%m%d%H%M%S)"

link_item() {
  local src="$1"
  local dest="$2"

  mkdir -p "$(dirname "$dest")"

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "Already linked: $dest -> $src"
    return
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    local backup="${dest}.bak.${TIMESTAMP}"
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

install_zsh() {
  echo "Installing Zsh configuration..."
  link_item "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
  link_item "$DOTFILES_DIR/zsh/.zsh_profile" "$HOME/.zsh_profile"
}

install_bash() {
  echo "Installing Bash configuration..."
  link_item "$DOTFILES_DIR/bash/.bashrc" "$HOME/.bashrc"
  link_item "$DOTFILES_DIR/bash/.bash_profile" "$HOME/.bash_profile"
}

install_all() {
  install_vim
  install_zsh
  install_bash
}

usage() {
  echo "Usage: $0 [app ...]"
  echo "Available apps: vim, zsh, bash, shell (zsh + bash)"
  echo "Run with no arguments to install all apps."
}

if [ "$#" -eq 0 ]; then
  install_all
else
  for app in "$@"; do
    case "$app" in
      vim) install_vim ;;
      zsh) install_zsh ;;
      bash) install_bash ;;
      shell) install_zsh; install_bash ;;
      -h|--help) usage; exit 0 ;;
      *) echo "Unknown app: $app" >&2; usage; exit 1 ;;
    esac
  done
fi
