" ============================================================================
" Vim Configuration Entry Point
" ============================================================================
" Reorganized modular layout:
"   ~/.vim/config/01-options.vim   - Editor options, UI, indentation, undo
"   ~/.vim/config/02-plugins.vim   - Plugin manager (vim-plug) & theme
"   ~/.vim/config/03-keyhelp.vim   - Keybind registry, Help popup & FZF search
"   ~/.vim/config/04-keybinds.vim  - All ergonomic keybindings
"
" Quick help inside Vim:
"   <Space>?   Show full keybind cheat-sheet
"   <Space>fk  Search keybinds interactively
" ============================================================================

" Set leader keys first so all plugins and mappings use <Space>
let mapleader = " "
let maplocalleader = " "

" Load modular configuration files in order
let s:config_dir = expand('~/.vim/config')
for s:file in ['01-options.vim', '02-plugins.vim', '03-keyhelp.vim', '04-keybinds.vim']
  let s:path = s:config_dir . '/' . s:file
  if filereadable(s:path)
    execute 'source' fnameescape(s:path)
  endif
endfor
