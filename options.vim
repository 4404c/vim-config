filetype plugin indent on   " detecta el lenguaje y aplica su indentación
syntax on                   " colores de sintaxis

set number                  " números de línea
set relativenumber          " números relativos (útil para saltar: 5j, 3k)

set expandtab               " Tab inserta espacios, no un tab real
set tabstop=4               " un tab se ve como 4 espacios
set shiftwidth=4            " >> y << indentan 4 espacios
set softtabstop=0           " Backspace borra de a 1 espacio (Tab sigue metiendo 4)
" Vim trae config propia para Python y Rust que vuelve a poner softtabstop=4;
" esto la pisa en cualquier lenguaje
autocmd FileType * setlocal softtabstop=0
set smartindent             " indenta solo al abrir una línea nueva

set showmatch               " resalta el paréntesis que cierra
set backspace=indent,eol,start  " Backspace borra todo normalmente

" Explorador de archivos (netrw)
let g:netrw_liststyle = 3   " vista de árbol
let g:netrw_banner = 0      " ocultar el texto de ayuda de arriba
let g:netrw_winsize = 25    " ancho del panel lateral (25% de la pantalla)
let g:netrw_list_hide = '\.swp$'   " ocultar archivos swap en el explorador


