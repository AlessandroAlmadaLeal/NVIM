" ALE ____________________________________________________

let g:ale_linters = {
\ 'html': ['htmlhint'],
\ 'css': ['stylelint'],
\ 'javascript': ['eslint'],
\ 'python': ['flake8', 'pylint'],
\ 'java': ['checkstyle'],
\ 'c': ['gcc', 'clang', 'cppcheck'],
\ 'cpp': ['g++', 'clang', 'clangd', 'cppcheck'],
\}

let g:ale_fixers = {
\ "*": ['trim_whitespace'],
\}

let g:ale_fix_on_save = 1
