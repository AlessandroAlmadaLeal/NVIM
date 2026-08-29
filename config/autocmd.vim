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
" Guias visuais de coluna do plugin COBOL.vim: desenha o colorcolumn nas
" bordas da Area A (coluna 8) e Area B (coluna 12), alem do limite de
" linha em 72 (formato fixo classico). A cor de fundo do colorcolumn ja
" esta definida em theme.vim (guibg=DarkRed).
let g:cobol_colorcolumns = 1

autocmd BufRead,BufNewFile *.cob,*.cbl,*.cpy set filetype=cobol
autocmd FileType cobolfree set cc=
autocmd BufNewFile *.cob	0read ~/lang/cobol/header.cob
autocmd BufNewFile *.cbl	0r ~/lang/cobol/header.cob
