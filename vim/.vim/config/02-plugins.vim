" ============================================================================
" 02-plugins.vim - Plugins (vim-plug), Colorscheme & Plugin Options
" ============================================================================

call plug#begin('~/.vim/plugged')

Plug 'morhetz/gruvbox'
Plug 'tpope/vim-commentary'
Plug 'preservim/nerdtree'

" Use system fzf.vim plugin if installed; otherwise manage via vim-plug
if !filereadable('/usr/share/vim/vimfiles/plugin/fzf.vim')
  Plug 'junegunn/fzf', {
    \ 'dir': '~/.fzf',
    \ 'do': './install --no-bash'
    \ }
endif
Plug 'junegunn/fzf.vim'

call plug#end()

" --- Colorscheme ------------------------------------------------------------
silent! colorscheme gruvbox

" --- NERDTree ---------------------------------------------------------------
let g:NERDTreeShowHidden = 1
let g:NERDTreeMinimalUI = 1
let g:NERDTreeQuitOnOpen = 0

" --- FZF --------------------------------------------------------------------
" Centered floating window layout when Vim supports popupwin
if has('popupwin')
  let g:fzf_layout = { 'window': { 'width': 0.85, 'height': 0.75 } }
endif
