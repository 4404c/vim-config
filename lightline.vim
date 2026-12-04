set laststatus=2   " mostrar la barra siempre, aunque haya una sola ventana
set noshowmode     " no mostrar "-- INSERT --" abajo: lightline ya lo muestra

let g:lightline = {
      \ 'colorscheme': 'distinguished',
      \ 'active': {
      \   'left': [ [ 'mode', 'paste' ],
      \             [ 'gitbranch', 'readonly', 'filename', 'modified' ] ]
      \ },
      \ 'component_function': {
      \   'gitbranch': 'gitbranch#name'
      \ },
      \ }
