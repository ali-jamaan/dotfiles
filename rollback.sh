#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

restore_item() {
  local dest="$1"

  if [ -L "$dest" ]; then
    local target
    target="$(readlink "$dest")"
    case "$target" in
      "$DOTFILES_DIR"/*)
        rm "$dest"
        echo "Removed symlink: $dest"
        ;;
      *)
        echo "Skipping $dest (points outside dotfiles: $target)"
        return
        ;;
    esac
  elif [ -e "$dest" ]; then
    echo "Skipping $dest (not a dotfiles symlink)"
    return
  fi

  local latest_backup=""
  local candidate
  for candidate in "${dest}.bak."*; do
    if [ -e "$candidate" ] || [ -L "$candidate" ]; then
      latest_backup="$candidate"
    fi
  done

  if [ -n "$latest_backup" ]; then
    mv "$latest_backup" "$dest"
    echo "Restored backup: $latest_backup -> $dest"
  else
    echo "No backup found for $dest"
  fi
}

rollback_vim() {
  echo "Rolling back Vim configuration..."
  restore_item "$HOME/.vimrc"
  restore_item "$HOME/.vim/autoload"
  restore_item "$HOME/.vim/config"
}

rollback_zsh() {
  echo "Rolling back Zsh configuration..."
  restore_item "$HOME/.zshrc"
  restore_item "$HOME/.zsh_profile"
}

rollback_bash() {
  echo "Rolling back Bash configuration..."
  restore_item "$HOME/.bashrc"
  restore_item "$HOME/.bash_profile"
}

rollback_all() {
  rollback_vim
  rollback_zsh
  rollback_bash
}

usage() {
  echo "Usage: $0 [app ...]"
  echo "Available apps: vim, zsh, bash, shell (zsh + bash)"
  echo "Run with no arguments to roll back all apps."
}

if [ "$#" -eq 0 ]; then
  rollback_all
else
  for app in "$@"; do
    case "$app" in
      vim) rollback_vim ;;
      zsh) rollback_zsh ;;
      bash) rollback_bash ;;
      shell) rollback_zsh; rollback_bash ;;
      -h|--help) usage; exit 0 ;;
      *) echo "Unknown app: $app" >&2; usage; exit 1 ;;
    esac
  done
fi
