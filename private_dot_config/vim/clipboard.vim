" clipboard

set clipboard=

function! YankToOSC52(text)
  let l:b64 = base64_encode(str2blob(split(a:text, "\n", 1)))
  if $TMUX != ''
    let l:osc = "\x1bPtmux;\x1b\x1b]52;c;" . l:b64 . "\x07\x1b\\"
  else
    let l:osc = "\x1b]52;c;" . l:b64 . "\x07"
  endif
  call echoraw(l:osc)
endfunction

augroup OSCYankAuto
  autocmd!
  autocmd TextYankPost * if v:event.operator ==# 'y' | call YankToOSC52(join(v:event.regcontents, "\n")) | endif
augroup END
