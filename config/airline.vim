" AIRLINE ________________________________________________
let g:airline_theme = 'simple'
let g:airline#extensions#tabline#enabled = 1
let g:airline_powerline_fonts = 1

" Integracao com o coc.nvim: mostra status/diagnosticos do coc na
" statusline do airline. A linha manual 'set statusline^=%{coc#status()}'
" que existia em cocconfig.vim nao tinha efeito com o airline ativo (ele
" sobrescreve a statusline sozinho), entao essa e a forma que funciona
" de verdade.
let g:airline#extensions#coc#enabled = 1
