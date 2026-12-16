# ============================================================================
# bash/.bashrc - Bash configuration
# ============================================================================

# Source global definitions
if [ -f /etc/bashrc ]; then
  . /etc/bashrc
fi

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d "$HOME/.bashrc.d" ]; then
  for rc in "$HOME/.bashrc.d"/*; do
    if [ -f "$rc" ]; then
      . "$rc"
    fi
  done
  unset rc
fi

# Load shared exports and aliases from dotfiles/common/exports_aliases.sh
_dotfiles_dir="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")/.." && pwd)"
if [ -f "$_dotfiles_dir/common/exports_aliases.sh" ]; then
  . "$_dotfiles_dir/common/exports_aliases.sh"
elif [ -f "$HOME/dotfiles/common/exports_aliases.sh" ]; then
  . "$HOME/dotfiles/common/exports_aliases.sh"
fi
unset _dotfiles_dir
