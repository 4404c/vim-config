" Qué servidor usar para cada lenguaje
let lspServers = [
      \ #{name: 'rust-analyzer', filetype: ['rust'],   path: exepath('rust-analyzer'), args: []},
      \ #{name: 'pylsp',         filetype: ['python'], path: exepath('pylsp'),         args: []},
      \ ]
autocmd User LspSetup call LspAddServer(lspServers)

" Opciones
let lspOpts = #{
      \ autoComplete: v:true,
      \ showDiagWithVirtualText: v:true,
      \ }
autocmd User LspSetup call LspOptionsSet(lspOpts)

" Atajos
nnoremap gd :LspGotoDefinition<CR>
nnoremap gr :LspShowReferences<CR>
nnoremap K  :LspHover<CR>
nnoremap [d :LspDiag prev<CR>
nnoremap ]d :LspDiag next<CR>
nnoremap <leader>rn :LspRename<CR>
nnoremap <leader>ca :LspCodeAction<CR>
nnoremap <leader>lf :LspFormat<CR>
