" Enable 24 bits colors (if terminal suports)
" OBS: no Neovim isso normalmente é desnecessário (truecolor já é nativo
" via 'set termguicolors' sozinho); os t_8f/t_8b abaixo são só um reforço
" pra quando esse mesmo init.vim for usado em Vim puro. Corrigi dois typos
" que quebravam a sequência de escape (%lum virou &lum, e um "." no lugar
" de ";"), então antes isso nunca funcionava de verdade em nenhum dos dois.
if exists('+termguicolors')
  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
  set termguicolors
endif

let g:sonokai_style = 'andromeda'
let g:sonokai_enable_italic = 1
let g:sonokai_disable_italic_comment = 0
let g:sonokai_diagnostic_line_highlight = 1
let g:sonokai_current_word = 'bold'
colorscheme sonokai

if(has("nvim"))
  highlight Normal guibg=NONE ctermbg=NONE
  highlight NormalNC guibg=NONE ctermbg=NONE
  " Cor puxada direto da paleta oficial do sonokai (style=andromeda,
  " tom "bg_red"), a mesma que o proprio tema usa pra fundos avermelhados
  " discretos (ex: linha de diagnostico de erro). Bem mais suave que o
  " "DarkRed" generico de terminal que estava aqui antes.
  highlight colorcolumn guibg=#55393d ctermbg=NONE
  highlight EndOfBuffer guibg=NONE ctermbg=NONE
endif
