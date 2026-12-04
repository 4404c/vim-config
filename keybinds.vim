" Tecla líder = Espacio (tiene que ir ANTES de cualquier atajo que la use)
let mapleader = " "

" Espacio + c + d → abrir el explorador de archivos
nnoremap <leader>cd :Ex<CR>

" fzf: buscar
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fg :Rg<CR>
nnoremap <leader>fb :Buffers<CR>

" Espacio + e → abrir/cerrar el árbol de archivos a la izquierda
nnoremap <leader>e :Lexplore<CR>

" Dentro del árbol: Espacio + r → recargar (para ver archivos nuevos)
" (<nowait>: no esperar a ver si escribís "Espacio r n" de renombrar)
autocmd FileType netrw nmap <buffer> <nowait> <leader>r <Plug>NetrwRefresh

" Atajo para ver atajos (LMAO) Espacio + ?
nnoremap <leader>? :vsplit ~/.vim/ATAJOS.md<CR>

" Terminal abajo Espacio + t
nnoremap <leader>t :bot term ++rows=12<CR>

" Espacio + g + g → lazygit en una ventana completa
nnoremap <leader>gg :tab term ++close lazygit<CR>


" :Comandos → abrir la lista de atajos en pantalla completa (cómodo en el celular)
command! Comandos tabedit ~/.vim/ATAJOS.md
