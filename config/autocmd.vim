"Make sure when the terminal display does not match with file pattern.
autocmd TermOpen * setlocal nonumber norelativenumber | startinsert

function! HighlightWordUnderCursor()
    " Evita execução em buffers especiais como NERDTree
    if &filetype ==# 'nerdtree'
        match none
        return
    endif

    " Pega o caractere sob o cursor e verifica se é palavra
    if getline('.')[col('.') - 1] !~# '[[:punct:][:blank:]]'
        exec 'match' 'Search' '/\V\<'.expand('<cword>').'\>/'
    else
        match none
    endif
endfunction

autocmd! CursorHold,CursorHoldI * call HighlightWordUnderCursor()

" ---- COBOL ----------------------------------------------------------
" Guias visuais de coluna do plugin COBOL.vim (formato fixo classico).
" Conferido direto no codigo-fonte do plugin (ftplugin/cobol.vim): com
" cobol_colorcolumns=1 ele seta colorcolumn=7,73,80 -> fim da area de
" sequencia numerica (col 7), limite da area de codigo fixo (col 73) e
" col 80. A cor de fundo do colorcolumn esta definida em theme.vim.
let g:cobol_colorcolumns = 1

" Formato fixo do COBOL depende de posicao literal de caractere (colunas
" 7/73/80 configuradas acima). Tab nao tem largura garantida entre
" editores/compilador, entao aqui SEMPRE usamos espaco, independente do
" 'noexpandtab' global (que e proposital pro Go, ver globalsets.vim).
autocmd FileType cobol setlocal expandtab

autocmd BufRead,BufNewFile *.cob,*.cbl,*.cpy set filetype=cobol
autocmd FileType cobolfree set cc=
" Insere o cabecalho em arquivos novos, so se o modelo existir.
autocmd BufNewFile *.cob,*.cbl if filereadable(expand('~/lang/cobol/header.cob')) | 0read ~/lang/cobol/header.cob | endif

" ---- Python -----------------------------------------------------------
" O 'noexpandtab' global (globalsets.vim) e pensado pro Go (gofmt exige
" tabs). Em Python isso colide com a PEP8, que pede espacos.
autocmd FileType python setlocal expandtab
