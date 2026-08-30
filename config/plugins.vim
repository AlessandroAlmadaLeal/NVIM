call plug#begin()
  Plug 'sainnhe/sonokai'
  Plug 'vim-airline/vim-airline'
  Plug 'vim-airline/vim-airline-themes'
  Plug 'ryanoasis/vim-devicons'
  Plug 'sheerun/vim-polyglot'
  Plug 'preservim/nerdtree'
  Plug 'tiagofumo/vim-nerdtree-syntax-highlight'
  Plug 'Xuyuanp/nerdtree-git-plugin'
  Plug 'dense-analysis/ale'
  Plug 'neoclide/coc.nvim', { 'branch' : 'release'}
  Plug 'honza/vim-snippets'
  Plug 'lukas-reineke/indent-blankline.nvim'
  Plug 'goolord/alpha-nvim'

  " COBOL: syntax/ftplugin/indent/folding dedicados.
  " O vim-polyglot NAO cobre COBOL, por isso este plugin separado.
  Plug 'https://codeberg.org/Jorenar/COBOL.vim.git'

  if(has("nvim"))
    Plug 'nvim-lua/plenary.nvim'
    Plug 'nvim-telescope/telescope.nvim'
  endif

call plug#end()
