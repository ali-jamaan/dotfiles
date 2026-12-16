# ============================================================================
# zsh/.zshrc - Zsh configuration
# ============================================================================

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Theme
ZSH_THEME="robbyrussell"

# Plugins
plugins=(git)

# Load Oh My Zsh
if [ -f "$ZSH/oh-my-zsh.sh" ]; then
  source "$ZSH/oh-my-zsh.sh"
fi

# Show username before the prompt
PROMPT="%n ${PROMPT}"

# Load shared exports and aliases from dotfiles/common/exports_aliases.sh
_dotfiles_dir="${${(%):-%x}:A:h:h}"
if [ -f "$_dotfiles_dir/common/exports_aliases.sh" ]; then
  source "$_dotfiles_dir/common/exports_aliases.sh"
elif [ -f "$HOME/dotfiles/common/exports_aliases.sh" ]; then
  source "$HOME/dotfiles/common/exports_aliases.sh"
fi
unset _dotfiles_dir

# Bun completions (zsh-specific)
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# >>> conda initialize >>>
if [ -f "$HOME/.local/anaconda3/bin/conda" ]; then
  __conda_setup="$("$HOME/.local/anaconda3/bin/conda" 'shell.zsh' 'hook' 2> /dev/null)"
  if [ $? -eq 0 ]; then
    eval "$__conda_setup"
  else
    if [ -f "$HOME/.local/anaconda3/etc/profile.d/conda.sh" ]; then
      . "$HOME/.local/anaconda3/etc/profile.d/conda.sh"
    else
      export PATH="$HOME/.local/anaconda3/bin:$PATH"
    fi
  fi
  unset __conda_setup
fi
# <<< conda initialize <<<

# Load local machine-specific overrides (not tracked in git)
for _local_rc in "$HOME/.zsh_local" "$HOME/.zshrc.local"; do
  [ -f "$_local_rc" ] && source "$_local_rc"
done
unset _local_rc
