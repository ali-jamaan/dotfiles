# ============================================================================
# common/exports_aliases.sh - Shared environment exports & aliases (Bash + Zsh)
# ============================================================================

# Locale & default editor
export LANG="${LANG:-en_US.UTF-8}"
export EDITOR="/usr/bin/vim"

# Helper to prepend a directory to PATH only if it exists and is not present
_dotfiles_prepend_path() {
  if [ -d "$1" ]; then
    case ":$PATH:" in
      *":$1:"*) ;;
      *) export PATH="$1:$PATH" ;;
    esac
  fi
}

# User local binaries (includes Antigravity CLI)
_dotfiles_prepend_path "$HOME/bin"
_dotfiles_prepend_path "$HOME/.local/bin"

# Bun
if [ -d "$HOME/.bun" ]; then
  export BUN_INSTALL="$HOME/.bun"
  _dotfiles_prepend_path "$BUN_INSTALL/bin"
fi

# pnpm
if [ -d "$HOME/.local/share/pnpm" ]; then
  export PNPM_HOME="$HOME/.local/share/pnpm"
  _dotfiles_prepend_path "$PNPM_HOME"
fi

# Turso
_dotfiles_prepend_path "$HOME/.turso"

unset -f _dotfiles_prepend_path

# Shared aliases
alias decomment='egrep -v "^[[:space:]]*((#|;|//|\").*)?$"'
alias copy='wl-copy'

# Optional: luamake alias (only active if the binary exists)
if [ -f "$HOME/personal/lua-language-server/3rd/luamake/luamake" ]; then
  alias luamake="$HOME/personal/lua-language-server/3rd/luamake/luamake"
fi
