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
      \ noNewlineInCompletion: v:true,
      \ diagVirtualTextAlign: 'after',
      \ diagVirtualTextWrap: 'truncate',
      \ }
autocmd User LspSetup call LspOptionsSet(lspOpts)

" Errores: actualizarlos también en modo inserción.
" El plugin los guarda hasta que apretás Esc; esto revisa cada 300 ms si hay
" errores nuevos esperando y los muestra (salvo con el menú de sugerencias abierto).
function! s:MostrarErroresPendientes(timer) abort
  if mode() ==# 'i' && !pumvisible() && get(b:, 'LspDiagsUpdatePending', v:false)
    let b:LspDiagsUpdatePending = v:false
    call lsp#diag#DiagsRefresh(bufnr())
  endif
endfunction
let s:timer_errores = -1
autocmd InsertEnter * let s:timer_errores = timer_start(300, function('s:MostrarErroresPendientes'), {'repeat': -1})
autocmd InsertLeave * call timer_stop(s:timer_errores)

" Autocompletado
" Tab: aceptar la sugerencia (si no elegiste ninguna, acepta la primera).
"      Sin menú de sugerencias, Tab inserta los 4 espacios de siempre.
inoremap <expr> <Tab> pumvisible()
      \ ? (complete_info(['selected']).selected == -1 ? "\<C-n>\<C-y>" : "\<C-y>")
      \ : "\<Tab>"
" Enter: aceptar solo si elegiste una sugerencia con Ctrl+n/Ctrl+p; si no, salto de línea
inoremap <expr> <CR> pumvisible() && complete_info(['selected']).selected != -1
      \ ? "\<C-y>" : "\<CR>"
" Ctrl+Espacio: pedir sugerencias a mano (por si dejaron de aparecer)
inoremap <C-Space> <Cmd>call lsp#completion#LspComplete(v:true)<CR>
inoremap <C-@> <Cmd>call lsp#completion#LspComplete(v:true)<CR>

" Atajos
nnoremap gd :LspGotoDefinition<CR>
nnoremap gr :LspShowReferences<CR>
nnoremap K  :LspHover<CR>
nnoremap [d :LspDiag prev<CR>
nnoremap ]d :LspDiag next<CR>
nnoremap <leader>d :LspDiag current<CR>
nnoremap <leader>D :LspDiag show<CR>
" En la lista de errores: Ctrl+d para cerrarla (como la terminal)
autocmd FileType qf nnoremap <buffer> <C-d> :close<CR>
nnoremap <leader>rn :LspRename<CR>
nnoremap <leader>ca :LspCodeAction<CR>
nnoremap <leader>lf :LspFormat<CR>
