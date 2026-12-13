" ============================================================================
" 03-keyhelp.vim - Keybind Registry, Help Cheat-Sheet & Interactive Search
" ============================================================================

" Reset registry on reload so :source $MYVIMRC never creates duplicates
let g:keyhelp_entries = []

" ----------------------------------------------------------------------------
" KeyMap(mode, lhs, rhs, category, desc [, opts])
"   Registers a keybind for Help/Search and defines the Vim mapping.
" ----------------------------------------------------------------------------
function! KeyMap(mode, lhs, rhs, category, desc, ...) abort
  let l:opts = a:0 > 0 ? a:1 : {}
  let l:noremap = get(l:opts, 'noremap', 1)
  let l:silent = get(l:opts, 'silent', 1)

  let l:cmd = l:noremap ? (a:mode . 'noremap') : (a:mode . 'map')
  let l:silent_flag = l:silent ? ' <silent>' : ''
  execute l:cmd . l:silent_flag . ' ' . a:lhs . ' ' . a:rhs

  let l:mode_names = {
        \ 'n': 'Normal',
        \ 'x': 'Visual',
        \ 'v': 'Visual',
        \ 'i': 'Insert',
        \ 'c': 'Cmd',
        \ 't': 'Term',
        \ }
  let l:mode_label = get(l:mode_names, a:mode, a:mode)
  let l:display_lhs = substitute(a:lhs, '<[Ll]eader>', '<Space>', 'g')

  call add(g:keyhelp_entries, {
        \ 'mode': l:mode_label,
        \ 'lhs': l:display_lhs,
        \ 'raw_lhs': a:lhs,
        \ 'rhs': a:rhs,
        \ 'category': a:category,
        \ 'desc': a:desc,
        \ })
endfunction

" ----------------------------------------------------------------------------
" Build formatted cheat-sheet lines grouped by category
" ----------------------------------------------------------------------------
function! s:BuildHelpLines() abort
  let l:categories = []
  let l:grouped = {}

  for l:entry in g:keyhelp_entries
    if !has_key(l:grouped, l:entry.category)
      call add(l:categories, l:entry.category)
      let l:grouped[l:entry.category] = []
    endif
    call add(l:grouped[l:entry.category], l:entry)
  endfor

  let l:lines = [
        \ 'VIM KEYBINDS CHEAT-SHEET',
        \ 'Keys: j/k scroll | / search keybinds | q or Esc close',
        \ '',
        \ ]

  for l:cat in l:categories
    let l:pad = repeat('─', max([2, 54 - strlen(l:cat)]))
    call add(l:lines, '── ' . l:cat . ' ' . l:pad)
    for l:e in l:grouped[l:cat]
      call add(l:lines, printf('  %-15s [%-6s] %s', l:e.lhs, l:e.mode, l:e.desc))
    endfor
    call add(l:lines, '')
  endfor

  call add(l:lines, '── Built-in Vim Quick Reminders ────────────────────────')
  call add(l:lines, '  u / Ctrl-r      [Normal] Undo / Redo')
  call add(l:lines, '  dd / yy / p     [Normal] Delete line / Yank line / Paste')
  call add(l:lines, '  /pattern        [Normal] Search forward (n next, N prev)')
  call add(l:lines, '  ciw / diw       [Normal] Change / Delete word under cursor')
  call add(l:lines, '  gcc / gc        [N / V ] Toggle comment (vim-commentary)')
  call add(l:lines, '  :KeysSearch     [Cmd   ] Fuzzy-search keybinds')
  call add(l:lines, '  :Maps           [Cmd   ] Fuzzy-search all Vim mappings')

  return l:lines
endfunction

" ----------------------------------------------------------------------------
" Floating popup scroll & interaction filter
" ----------------------------------------------------------------------------
function! s:ScrollPopup(id, delta) abort
  let l:pos = popup_getpos(a:id)
  let l:opts = popup_getoptions(a:id)
  let l:cur = get(l:opts, 'firstline', 1)
  if l:cur <= 0
    let l:cur = l:pos.firstline
  endif
  let l:buf = winbufnr(a:id)
  let l:total = len(getbufline(l:buf, 1, '$'))
  let l:max_first = max([1, l:total - l:pos.core_height + 1])
  let l:next = min([l:max_first, max([1, l:cur + a:delta])])
  call popup_setoptions(a:id, {'firstline': l:next})
endfunction

function! s:HelpPopupFilter(id, key) abort
  if a:key ==# 'q' || a:key ==# "\<Esc>" || a:key ==# '?'
    call popup_close(a:id)
    return 1
  elseif a:key ==# '/' || a:key ==# 's' || a:key ==# 'f'
    call popup_close(a:id)
    call timer_start(10, {-> KeysSearch()})
    return 1
  elseif a:key ==# 'j' || a:key ==# "\<Down>"
    call s:ScrollPopup(a:id, 1)
    return 1
  elseif a:key ==# 'k' || a:key ==# "\<Up>"
    call s:ScrollPopup(a:id, -1)
    return 1
  elseif a:key ==# "\<C-d>" || a:key ==# ' '
    call s:ScrollPopup(a:id, 10)
    return 1
  elseif a:key ==# "\<C-u>"
    call s:ScrollPopup(a:id, -10)
    return 1
  elseif a:key ==# 'g'
    call popup_setoptions(a:id, {'firstline': 1})
    return 1
  elseif a:key ==# 'G'
    call s:ScrollPopup(a:id, 9999)
    return 1
  endif
  return 0
endfunction

" ----------------------------------------------------------------------------
" KeysHelp([use_buffer]) - Show full keybind cheat-sheet
" ----------------------------------------------------------------------------
function! KeysHelp(...) abort
  let l:lines = s:BuildHelpLines()
  let l:use_buffer = a:0 > 0 && a:1

  if has('popupwin') && !l:use_buffer
    let l:height = max([5, min([&lines - 6, len(l:lines)])])
    let l:width = max([40, min([&columns - 8, 76])])
    let l:winid = popup_create(l:lines, {
          \ 'title': ' Keybinds Help (j/k scroll | / search | q close) ',
          \ 'minwidth': l:width,
          \ 'maxwidth': l:width,
          \ 'minheight': l:height,
          \ 'maxheight': l:height,
          \ 'border': [],
          \ 'padding': [0, 1, 0, 1],
          \ 'scrollbar': 1,
          \ 'firstline': 1,
          \ 'mapping': 0,
          \ 'zindex': 200,
          \ 'filter': function('s:HelpPopupFilter'),
          \ })
    call win_execute(l:winid, 'call clearmatches()')
    call win_execute(l:winid, 'call matchadd("Title", "^VIM KEYBINDS CHEAT-SHEET\\|^── .*")')
    call win_execute(l:winid, 'call matchadd("Special", "^  \\zs\\S\\+")')
    call win_execute(l:winid, 'call matchadd("Type", "\\[\\(Normal\\|Visual\\|Insert\\|Cmd   \\|N / V \\)\\]")')
    call win_execute(l:winid, 'call matchadd("Comment", "^Keys: .*")')
    return
  endif

  " Scratch split buffer fallback (also usable via :KeysHelp!)
  let l:bufnr = bufnr('__KeybindsHelp__')
  if l:bufnr != -1 && bufwinnr(l:bufnr) != -1
    execute bufwinnr(l:bufnr) . 'wincmd w'
  else
    botright new __KeybindsHelp__
  endif
  setlocal buftype=nofile bufhidden=wipe noswapfile nobuflisted modifiable
  silent %delete _
  call setline(1, l:lines)
  setlocal nomodifiable
  nnoremap <buffer> <silent> q :close<CR>
  nnoremap <buffer> <silent> <Esc> :close<CR>
endfunction

" ----------------------------------------------------------------------------
" KeysSearch() - Interactive fuzzy search over all keybinds
" ----------------------------------------------------------------------------
function! s:OnKeySelected(line) abort
  let l:parts = split(a:line, "\t")
  if empty(l:parts)
    return
  endif
  let l:idx = str2nr(l:parts[0])
  if l:idx >= 0 && l:idx < len(g:keyhelp_entries)
    let l:e = g:keyhelp_entries[l:idx]
    redraw
    echohl Title
    echom printf('Keybind: %s  [%s]  —  %s  (maps to: %s)', l:e.lhs, l:e.mode, l:e.desc, l:e.rhs)
    echohl None
  endif
endfunction

function! KeysSearch() abort
  if empty(g:keyhelp_entries)
    echom 'No keybinds registered.'
    return
  endif

  if exists('*fzf#run')
    let l:source = []
    for l:i in range(len(g:keyhelp_entries))
      let l:e = g:keyhelp_entries[l:i]
      let l:row = printf("%d\t%-18s  %-14s  [%-6s]  %s",
            \ l:i, '[' . l:e.category . ']', l:e.lhs, l:e.mode, l:e.desc)
      call add(l:source, l:row)
    endfor

    call fzf#run(fzf#wrap({
          \ 'source': l:source,
          \ 'sink': function('s:OnKeySelected'),
          \ 'options': [
          \   '--delimiter=\t',
          \   '--with-nth=2..',
          \   '--tiebreak=index',
          \   '--prompt=Keybind> ',
          \   '--header=Search by action, category, or key | Enter: show details | Esc: close',
          \ ],
          \ }))
    return
  endif

  " Pure-Vim fallback if fzf is unavailable
  call inputsave()
  let l:query = input('Search keybinds: ')
  call inputrestore()
  if empty(l:query)
    return
  endif

  let l:matches = []
  for l:e in g:keyhelp_entries
    let l:blob = l:e.category . ' ' . l:e.lhs . ' ' . l:e.mode . ' ' . l:e.desc
    if l:blob =~? l:query
      call add(l:matches, printf('  %-15s [%-6s] (%s) %s', l:e.lhs, l:e.mode, l:e.category, l:e.desc))
    endif
  endfor

  if empty(l:matches)
    echom 'No keybinds matching: ' . l:query
  elseif has('popupwin')
    call insert(l:matches, 'Matches for "' . l:query . '" (q/Esc to close):', 0)
    call popup_create(l:matches, {
          \ 'title': ' Keybind Search Results ',
          \ 'border': [],
          \ 'padding': [0, 1, 0, 1],
          \ 'filter': function('s:HelpPopupFilter'),
          \ 'zindex': 200,
          \ })
  else
    echom join(l:matches, "\n")
  endif
endfunction

" Expose user commands
command! -bang KeysHelp call KeysHelp(<bang>0)
command! KeysSearch call KeysSearch()
