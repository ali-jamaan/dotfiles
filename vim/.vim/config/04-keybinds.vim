" ============================================================================
" 04-keybinds.vim - Ergonomic, Conflict-Free Keybindings
" ============================================================================
" Every keybind registered via KeyMap() automatically appears in:
"   <Space>?   - Categorized Keybind Cheat-Sheet
"   <Space>fk  - Fuzzy Search Keybinds
" ============================================================================

" --- Helper functions for Wayland clipboard ---------------------------------
function! WaylandCopy() range abort
  if !executable('wl-copy')
    echohl WarningMsg | echom 'wl-copy not found' | echohl None
    return
  endif
  if empty($WAYLAND_DISPLAY)
    echohl WarningMsg | echom 'WAYLAND_DISPLAY is not set' | echohl None
    return
  endif
  silent execute a:firstline . ',' . a:lastline . 'w !wl-copy >/dev/null 2>&1'
  echom 'Copied to Wayland clipboard'
endfunction

function! WaylandPaste() abort
  if !executable('wl-paste')
    echohl WarningMsg | echom 'wl-paste not found' | echohl None
    return
  endif
  if empty($WAYLAND_DISPLAY)
    echohl WarningMsg | echom 'WAYLAND_DISPLAY is not set' | echohl None
    return
  endif
  silent read !wl-paste --no-newline 2>/dev/null
endfunction

" ============================================================================
" 1. Help & Keybind Discovery
" ============================================================================
call KeyMap('n', '<leader>?', ':KeysHelp<CR>', 'Help & Search', 'Open keybind cheat-sheet popup')
call KeyMap('n', '<leader>fk', ':KeysSearch<CR>', 'Find (FZF)', 'Search custom keybinds interactively')
call KeyMap('n', '<leader>fm', ':Maps<CR>', 'Find (FZF)', 'Search all Vim mappings (including plugins)')

" ============================================================================
" 2. Files, Saving & Exiting
" ============================================================================
call KeyMap('n', '<leader>w', ':w<CR>', 'Files & Exit', 'Save current file')
call KeyMap('n', '<leader>q', ':q<CR>', 'Files & Exit', 'Quit current window')
call KeyMap('n', '<leader>x', ':wq<CR>', 'Files & Exit', 'Save and quit current window')
call KeyMap('n', '<leader>Q', ':qa!<CR>', 'Files & Exit', 'Force quit all without saving')
call KeyMap('n', '<leader>e', ':NERDTreeToggle<CR>', 'Files & Exit', 'Toggle NERDTree file sidebar')
call KeyMap('n', '<leader>E', ':Ex<CR>', 'Files & Exit', 'Open built-in netrw file explorer')
call KeyMap('n', '<leader>pv', ':Ex<CR>', 'Files & Exit', 'Open built-in netrw file explorer')

" ============================================================================
" 3. Fuzzy Finding (FZF)
" ============================================================================
call KeyMap('n', '<leader>ff', ':Files<CR>', 'Find (FZF)', 'Find files in current directory')
call KeyMap('n', '<leader>fr', ':History<CR>', 'Find (FZF)', 'Find recently opened files')
call KeyMap('n', '<leader>fb', ':Buffers<CR>', 'Find (FZF)', 'Switch between open buffers')
call KeyMap('n', '<leader>fg', ':BLines<CR>', 'Find (FZF)', 'Search lines in current file')
call KeyMap('n', '<leader>fG', ':Lines<CR>', 'Find (FZF)', 'Search lines across all open buffers')
call KeyMap('n', '<leader>fc', ':Commands<CR>', 'Find (FZF)', 'Search Vim commands')

" ============================================================================
" 4. Windows, Splits & Buffers
" ============================================================================
call KeyMap('n', '<C-h>', '<C-w>h', 'Windows & Buffers', 'Focus left window')
call KeyMap('n', '<C-j>', '<C-w>j', 'Windows & Buffers', 'Focus lower window')
call KeyMap('n', '<C-k>', '<C-w>k', 'Windows & Buffers', 'Focus upper window')
call KeyMap('n', '<C-l>', '<C-w>l', 'Windows & Buffers', 'Focus right window')
call KeyMap('n', '<leader>sv', ':vsplit<CR>', 'Windows & Buffers', 'Split window vertically')
call KeyMap('n', '<leader>sh', ':split<CR>', 'Windows & Buffers', 'Split window horizontally')
call KeyMap('n', '<leader>sc', ':close<CR>', 'Windows & Buffers', 'Close current split window')
call KeyMap('n', '<leader>se', '<C-w>=', 'Windows & Buffers', 'Equalize split sizes')
call KeyMap('n', '<C-Up>', ':resize +2<CR>', 'Windows & Buffers', 'Increase split height')
call KeyMap('n', '<C-Down>', ':resize -2<CR>', 'Windows & Buffers', 'Decrease split height')
call KeyMap('n', '<C-Left>', ':vertical resize -2<CR>', 'Windows & Buffers', 'Decrease split width')
call KeyMap('n', '<C-Right>', ':vertical resize +2<CR>', 'Windows & Buffers', 'Increase split width')
call KeyMap('n', '<leader>bn', ':bnext<CR>', 'Windows & Buffers', 'Go to next buffer')
call KeyMap('n', '<leader>bp', ':bprevious<CR>', 'Windows & Buffers', 'Go to previous buffer')
call KeyMap('n', '<leader>bd', ':bdelete<CR>', 'Windows & Buffers', 'Close current buffer')

" ============================================================================
" 5. Editing, Comments & Navigation
" ============================================================================
call KeyMap('i', 'jk', '<Esc>', 'Editing', 'Exit Insert mode quickly')
call KeyMap('n', '<leader><Space>', ':nohlsearch<CR>', 'Editing', 'Clear search highlights')
call KeyMap('n', '<leader>c', '<Plug>CommentaryLine', 'Editing', 'Toggle comment on current line', {'noremap': 0})
call KeyMap('x', '<leader>c', '<Plug>Commentary', 'Editing', 'Toggle comment on selected lines', {'noremap': 0})
call KeyMap('x', '<', '<gv', 'Editing', 'Indent left and keep selection')
call KeyMap('x', '>', '>gv', 'Editing', 'Indent right and keep selection')
call KeyMap('x', 'J', ":m '>+1<CR>gv=gv", 'Editing', 'Move selected lines down')
call KeyMap('x', 'K', ":m '<-2<CR>gv=gv", 'Editing', 'Move selected lines up')
call KeyMap('n', 'n', 'nzzzv', 'Editing', 'Next search match (centered)')
call KeyMap('n', 'N', 'Nzzzv', 'Editing', 'Previous search match (centered)')
call KeyMap('n', '<C-d>', '<C-d>zz', 'Editing', 'Scroll half-page down (centered)')
call KeyMap('n', '<C-u>', '<C-u>zz', 'Editing', 'Scroll half-page up (centered)')

" ============================================================================
" 6. Clipboard (Wayland)
" ============================================================================
call KeyMap('x', '<leader>y', ':call WaylandCopy()<CR>', 'Clipboard', 'Copy selection to system clipboard')
call KeyMap('x', '<C-c>', ':call WaylandCopy()<CR>', 'Clipboard', 'Copy selection to system clipboard (Ctrl-C)')
call KeyMap('n', '<leader>Y', ':.call WaylandCopy()<CR>', 'Clipboard', 'Copy current line to system clipboard')
call KeyMap('n', '<leader>p', ':call WaylandPaste()<CR>', 'Clipboard', 'Paste from system clipboard below cursor')

" ============================================================================
" 7. Toggles & Vim Config
" ============================================================================
call KeyMap('n', '<leader>ts', ':setlocal spell!<CR>', 'Toggles & Config', 'Toggle spellcheck')
call KeyMap('n', '<leader>tn', ':setlocal relativenumber!<CR>', 'Toggles & Config', 'Toggle relative line numbers')
call KeyMap('n', '<leader>tw', ':setlocal wrap!<CR>', 'Toggles & Config', 'Toggle line wrap')
call KeyMap('n', '<leader>vr', ':source $MYVIMRC<CR>:echom "Vim config reloaded!"<CR>', 'Toggles & Config', 'Reload Vim configuration')
call KeyMap('n', '<leader>vc', ':edit $MYVIMRC<CR>', 'Toggles & Config', 'Open main .vimrc')
call KeyMap('n', '<leader>vk', ':edit ~/.vim/config/04-keybinds.vim<CR>', 'Toggles & Config', 'Edit keybinds file')
