" A tecla leader nunca estava definida (ficava no padrao \, barra invertida).
" Definindo aqui pois popup.vim, telescope.vim e cocconfig.vim ja assumem
" o uso de <leader>. Se esse arquivo nao for o primeiro a ser sourced no
" seu init.vim, mova esta linha pra la (precisa vir antes dos mapeamentos).
let mapleader = " "

syntax on
set nu
set fillchars=eob:¦
set cursorline
set cursorlineopt=number
set tabstop=4
set softtabstop=4
set shiftwidth=4
set noexpandtab
set smarttab
set smartindent
set incsearch
set ignorecase
set smartcase
set scrolloff=8
set signcolumn=yes
set cmdheight=2
set updatetime=300
set encoding=utf-8
set nobackup
set nowritebackup
set splitright
set splitbelow
set autoread
set mouse=a
set clipboard=unnamedplus
filetype on
filetype plugin on
filetype indent on

" Recomendado pelo proprio coc.nvim: evita que buffers com alteracao nao
" salva sejam forcados a fechar ao trocar de janela/buffer (comum quando
" se navega entre arquivos via gd, gr, CocList etc.)
set hidden
" Deixa as mensagens de completion/diagnostico do coc mais enxutas
set shortmess+=c
