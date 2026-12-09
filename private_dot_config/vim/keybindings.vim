" vim-floaterm (external program) -----------------------------------------------
" lazygit
nnoremap <silent> <Leader>g :FloatermNew --autoclose=always --height=0.95 --width=0.95 lazygit<CR>
" yazi
nnoremap <silent> <leader>e :FloatermNew --autoclose=always --opener=edit --height=0.95 --width=0.95 yazi<CR>

" easy motion (external plugin)-----------------------------------------------
map <Leader>f <Plug>(easymotion-f)
map <Leader>F <Plug>(easymotion-F)
map <Leader>w <Plug>(easymotion-w)
map <Leader>b <Plug>(easymotion-b)
map <Leader>s <Plug>(easymotion-s2)
map <Leader>/ <Plug>(easymotion-sn)

" Expand snippet
imap <expr> <CR> vsnip#expandable() ? '<Plug>(vsnip-expand)' : '<CR>'
smap <expr> <C-j> vsnip#expandable() ? '<Plug>(vsnip-expand)' : '<C-j>'

" Jump forward/backward in snippet placeholders
imap <expr> <Tab>   vsnip#jumpable(1)  ? '<Plug>(vsnip-jump-next)' : '<Tab>'
smap <expr> <Tab>   vsnip#jumpable(1)  ? '<Plug>(vsnip-jump-next)' : '<Tab>'
imap <expr> <S-Tab> vsnip#jumpable(-1) ? '<Plug>(vsnip-jump-prev)' : '<S-Tab>'
smap <expr> <S-Tab> vsnip#jumpable(-1) ? '<Plug>(vsnip-jump-prev)' : '<S-Tab>'

" television (external program, via vim-floaterm) ------------------------------
nnoremap <silent> <Leader>ff :FloatermNew --autoclose=always --opener=edit --height=0.95 --width=0.95 tv files<CR>
nnoremap <silent> <Leader>fg :FloatermNew --autoclose=always --opener=edit --height=0.95 --width=0.95 tv text<CR>

" lsp (external plugin)---------------------------------------------------------
nnoremap <silent> gh :LspHover<CR>
nnoremap <silent> gd :LspGotoDefinition<CR>
nnoremap <silent> gr :LspRename<CR>
nnoremap <silent> <leader>x :LspDiagCurrent<CR>
nnoremap <silent> <leader><S-x> :LspDiagShow<CR>

