" vim-floaterm wrapper for television (tv)
" Usage: :FloatermNew [--opener=edit] tv [channel]
"   e.g. :FloatermNew --opener=edit tv files
"        :FloatermNew --opener=edit tv text
"   <CR>  : open selected entries (`text` entries jump to the line)
"   <C-q> : send selected entries to the quickfix list
"   <C-y> : copy selected entries to the clipboard

let s:expect_keys = ['ctrl-q', 'ctrl-y']

function! floaterm#wrapper#tv#(cmd, jobopts, config) abort
  " pickers are expected to be closed once they exit
  let a:config.autoclose = get(a:config, 'autoclose', 'always')
  let s:tv_tmpfile = tempname()
  let cmd = a:cmd
  if cmd !~# '--expect'
    let cmd .= ' --expect ' . shellescape(join(s:expect_keys, ';'))
  endif
  let cmd .= ' > ' . shellescape(s:tv_tmpfile)
  let cmd = [&shell, &shellcmdflag, cmd]
  let jobopts = {'on_exit': funcref('s:tv_callback')}
  call floaterm#util#deep_extend(a:jobopts, jobopts)
  return [v:false, cmd]
endfunction

" `files` entries are paths, `text` entries look like `path:line`
function! s:to_location(entry) abort
  let m = matchlist(a:entry, '^\(.\{-}\):\(\d\+\)\%(:.*\)\=$')
  if !empty(m) && filereadable(m[1])
    return {'filename': fnamemodify(m[1], ':p'), 'lnum': str2nr(m[2]), 'text': a:entry}
  endif
  return {'filename': fnamemodify(a:entry, ':p'), 'lnum': 1, 'text': a:entry}
endfunction

function! s:tv_callback(job, data, event, opener) abort
  if !filereadable(s:tv_tmpfile)
    return
  endif
  let lines = readfile(s:tv_tmpfile)
  call delete(s:tv_tmpfile)
  " With --expect, the first line is the pressed key (empty for <CR>)
  let key = ''
  if !empty(lines) && (lines[0] ==# '' || index(s:expect_keys, lines[0]) >= 0)
    let key = remove(lines, 0)
  endif
  call filter(lines, 'v:val !=# ""')
  if empty(lines)
    return
  endif
  if has('nvim')
    call floaterm#window#hide(bufnr('%'))
  endif
  if key ==# 'ctrl-y'
    let text = join(lines, "\n")
    call setreg('"', text)
    if exists('*YankToOSC52')
      call YankToOSC52(text)
    endif
    echo printf('tv: copied %d entr%s', len(lines), len(lines) == 1 ? 'y' : 'ies')
    return
  endif
  let locations = map(lines, 's:to_location(v:val)')
  if key ==# 'ctrl-q'
    call setqflist(locations)
    copen
    return
  endif
  call floaterm#util#open(locations, a:opener)
endfunction
