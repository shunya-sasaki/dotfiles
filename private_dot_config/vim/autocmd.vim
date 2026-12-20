augroup LspFormatOnSave
  autocmd!
  autocmd User LspAttached {
    if index(['python', 'typescript', 'typescriptreact', 'rust', 'cpp', 'c'], &filetype) >=0
      autocmd BufWritePre <buffer> silent! LspFixAll
      autocmd BufWritePre <buffer> silent! LspOrganizeImports
      autocmd BufWritePre <buffer> silent! LspFormat
    endif
  }
augroup END
