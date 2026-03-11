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
  Plug 'spgennard/vim-cobol'

  if(has("nvim"))
    Plug 'nvim-lua/plenary.nvim'
    Plug 'nvim-telescope/telescope.nvim'
  endif

call plug#end()
