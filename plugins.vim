" Todo lo que esté entre begin y end es un plugin
call plug#begin('~/.vim/plugged')

Plug 'Lokaltog/vim-distinguished'   " tema de colores
Plug 'junegunn/fzf'                 " conecta vim con el programa fzf
Plug 'junegunn/fzf.vim'             " comandos listos: :Files, :Rg, :Buffers
Plug 'itchyny/lightline.vim'        " barra de estado
Plug 'itchyny/vim-gitbranch'        " le dice a lightline en qué rama de git estás
Plug 'yegappan/lsp'                 " cliente LSP (habla con rust-analyzer y pylsp)
Plug 'LunarWatcher/auto-pairs'     " cierra solo ( [ { " '

call plug#end()
