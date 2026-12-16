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

# Prompt matching Oh My Zsh robbyrussell theme (arrow + dir + git branch)
_bash_prompt_cmd() {
  local exit_code=$?
  local arrow_color='\[\e[1;32m\]'
  [ $exit_code -ne 0 ] && arrow_color='\[\e[1;31m\]'

  local git_part=""
  if command -v git >/dev/null 2>&1; then
    local branch
    branch="$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)"
    if [ -n "$branch" ]; then
      local dirty=""
      [ -n "$(git status --porcelain 2>/dev/null | head -n1)" ] && dirty=" \[\e[33m\]✗\[\e[0m\]"
      git_part=" \[\e[1;34m\]git:(\[\e[31m\]${branch}\[\e[1;34m\])\[\e[0m\]${dirty}"
    fi
  fi

  PS1="\u ${arrow_color}➜\[\e[0m\]  \[\e[36m\]\W\[\e[0m\]${git_part} "
}
PROMPT_COMMAND=_bash_prompt_cmd

# >>> conda initialize >>>
if [ -f "$HOME/.local/anaconda3/bin/conda" ]; then
  __conda_setup="$("$HOME/.local/anaconda3/bin/conda" 'shell.bash' 'hook' 2> /dev/null)"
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
for _local_rc in "$HOME/.bash_local" "$HOME/.bashrc.local"; do
  [ -f "$_local_rc" ] && . "$_local_rc"
done
unset _local_rc
