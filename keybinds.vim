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

" --- Mover líneas / bloques con Alt+flechas o Alt+j/k (como en VS Code) ---
" Hacer que la terminal reconozca Alt+j / Alt+k
execute "set <A-j>=\ej"
execute "set <A-k>=\ek"
set ttimeout ttimeoutlen=50

" Visual (V + flechas): mover el bloque seleccionado, mantiene la selección
vnoremap <A-j> :m '>+1<CR>gv=gv
vnoremap <A-k> :m '<-2<CR>gv=gv
vnoremap <A-Down> :m '>+1<CR>gv=gv
vnoremap <A-Up> :m '<-2<CR>gv=gv

" Normal: mover la línea actual
nnoremap <A-j> :m .+1<CR>==
nnoremap <A-k> :m .-2<CR>==
nnoremap <A-Down> :m .+1<CR>==
nnoremap <A-Up> :m .-2<CR>==

" Insert: mover la línea actual sin salir de insert
inoremap <A-j> <Esc>:m .+1<CR>==gi
inoremap <A-k> <Esc>:m .-2<CR>==gi
inoremap <A-Down> <Esc>:m .+1<CR>==gi
inoremap <A-Up> <Esc>:m .-2<CR>==gi

" --- Indentar en modo visual sin perder la selección (como en VS Code) ---
vnoremap > >gv
vnoremap < <gv
vnoremap <Tab> >gv
vnoremap <S-Tab> <gv
