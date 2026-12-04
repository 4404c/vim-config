" Tema de lightline hecho con los colores de distinguished
" Cada color: [ 'hex para termguicolors', número para terminales de 256 colores ]

" Grises (del fondo negro al blanco)
let s:negro    = [ '#000000', 16  ]
let s:gris1    = [ '#1c1c1c', 234 ]
let s:gris2    = [ '#303030', 236 ]
let s:gris3    = [ '#444444', 238 ]
let s:gris4    = [ '#585858', 240 ]
let s:gris5    = [ '#808080', 244 ]
let s:gris6    = [ '#9e9e9e', 247 ]
let s:blanco   = [ '#ffffff', 231 ]

" Colores de acento (los mismos que usa la sintaxis del tema)
let s:dorado   = [ '#d7af5f', 179 ]   " funciones
let s:verde    = [ '#afd787', 150 ]   " Special
let s:azul     = [ '#5f87af', 67  ]   " tipos
let s:naranja  = [ '#d7875f', 173 ]   " números y keywords
let s:rojo     = [ '#af0000', 124 ]   " errores

let s:p = {'normal': {}, 'inactive': {}, 'insert': {}, 'replace': {}, 'visual': {}, 'tabline': {}}

" Cada par es [ color del texto, color del fondo ]
let s:p.normal.left    = [ [ s:negro, s:dorado ],  [ s:blanco, s:gris3 ] ]
let s:p.insert.left    = [ [ s:negro, s:verde ],   [ s:blanco, s:gris3 ] ]
let s:p.visual.left    = [ [ s:blanco, s:azul ],   [ s:blanco, s:gris3 ] ]
let s:p.replace.left   = [ [ s:negro, s:naranja ], [ s:blanco, s:gris3 ] ]
let s:p.normal.middle  = [ [ s:gris6, s:gris2 ] ]
let s:p.normal.right   = [ [ s:negro, s:gris5 ],   [ s:blanco, s:gris3 ] ]

let s:p.inactive.left   = [ [ s:gris5, s:gris1 ], [ s:gris5, s:gris1 ] ]
let s:p.inactive.middle = [ [ s:gris4, s:gris1 ] ]
let s:p.inactive.right  = [ [ s:gris5, s:gris1 ], [ s:gris5, s:gris1 ] ]

let s:p.tabline.left   = [ [ s:blanco, s:gris3 ] ]
let s:p.tabline.tabsel = [ [ s:negro, s:dorado ] ]
let s:p.tabline.middle = [ [ s:gris5, s:gris2 ] ]
let s:p.tabline.right  = [ [ s:blanco, s:gris3 ] ]

let s:p.normal.error   = [ [ s:blanco, s:rojo ] ]
let s:p.normal.warning = [ [ s:negro, s:naranja ] ]

let g:lightline#colorscheme#distinguished#palette = lightline#colorscheme#flatten(s:p)
