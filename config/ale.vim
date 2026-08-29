" ALE ____________________________________________________

" Linter customizado para COBOL usando o GnuCOBOL (comando `cobc`).
" -fsyntax-only faz so a checagem sintatica, sem gerar binario.
" Requer o pacote gnucobol/open-cobol instalado (cobc no PATH).
" OBS: o formato de erro do cobc muda um pouco entre versoes do GnuCOBOL;
" se os erros nao aparecerem certinho, ajuste o 'callback' abaixo (rode
" `cobc -fsyntax-only -Wall algum_arquivo.cob` no terminal pra ver o
" formato real e comparar com autoload/ale/handlers/gcc.vim).
call ale#linter#Define('cobol', {
\   'name': 'cobc',
\   'executable': 'cobc',
\   'command': 'cobc -fsyntax-only -Wall %s',
\   'callback': 'ale#handlers#gcc#HandleGCCFormat',
\   'output_stream': 'stderr',
\})

let g:ale_linters = {
\ 'html': ['htmlhint'],
\ 'css': ['stylelint'],
\ 'javascript': ['eslint'],
\ 'python': ['flake8', 'pylint'],
\ 'java': ['checkstyle'],
\ 'c': ['gcc', 'clang', 'cppcheck'],
\ 'cpp': ['g++', 'clang', 'clangd', 'cppcheck'],
\ 'go': ['govet'],
\ 'cobol': ['cobc'],
\ 'sh': ['shellcheck'],
\}
" Rust nao tem linter do ALE de propósito: o coc-rust-analyzer (LSP) ja
" cobre diagnosticos em tempo real, evitando erros duplicados na tela.

let g:ale_fixers = {
\ '*': ['trim_whitespace'],
\ 'rust': ['rustfmt'],
\ 'go': ['gofmt', 'goimports'],
\ 'sh': ['shfmt'],
\}

let g:ale_fix_on_save = 1
