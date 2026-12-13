" ============================================================================
" 01-options.vim - General Editor Settings, UI, Indentation & Persistence
" ============================================================================

" --- Timing & Responsiveness ------------------------------------------------
set timeoutlen=400        " Wait 400ms for multi-key leader sequences
set ttimeoutlen=10        " Instant <Esc> in terminal Vim
set updatetime=300        " Faster UI updates
set hidden                " Allow switching buffers with unsaved changes
set mouse=a               " Enable mouse scrolling & pane resizing

" --- UI & Visuals -----------------------------------------------------------
set number                " Show line numbers
set cursorline            " Highlight the current line
set scrolloff=8           " Keep 8 lines visible above/below cursor
set sidescrolloff=8       " Keep 8 columns visible left/right of cursor
set signcolumn=yes        " Always reserve sign column to prevent jitter
set showcmd               " Show partial keystrokes in bottom right
set laststatus=2          " Always display statusline
set wildmenu              " Enhanced command-line tab completion
set wildmode=longest:full,full
set splitbelow            " Horizontal splits open below
set splitright            " Vertical splits open to the right

if has('termguicolors')
  set termguicolors         " Enable 24-bit RGB colors in terminal
endif
set background=dark

" --- Indentation & Formatting -----------------------------------------------
set expandtab             " Convert tabs to spaces
set shiftwidth=2          " Indent width = 2 spaces
set tabstop=2             " Tab display width = 2 spaces
set softtabstop=2         " Backspace deletes 2 spaces
set autoindent
set smartindent

" --- Search & Spelling ------------------------------------------------------
set ignorecase            " Case-insensitive search...
set smartcase             " ...unless query contains uppercase letters
set incsearch             " Highlight matches while typing
set hlsearch              " Keep search results highlighted (<Esc> clears)
set spell                 " Enable spellchecking (toggle with <Space>ts)
set spelllang=en_us

" --- Clipboard & Files (Persistent Undo & Clean Swap Dir) -------------------
set clipboard=unnamedplus

let s:undo_dir = expand('~/.vim/undo')
if !isdirectory(s:undo_dir)
  call mkdir(s:undo_dir, 'p', 0700)
endif
let &undodir = s:undo_dir
set undofile              " Persist undo history across sessions

let s:swap_dir = expand('~/.vim/swap')
if !isdirectory(s:swap_dir)
  call mkdir(s:swap_dir, 'p', 0700)
endif
let &directory = s:swap_dir . '//'
