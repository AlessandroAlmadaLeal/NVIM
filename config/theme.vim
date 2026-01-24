" Enable 24 bits colors (if terminal suports)
if exists('+termguicolors')
  let &t_8f = "\<Esc>[38;2;%lu;%lu;&lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu.%lum"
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
  highlight colorcolumn guibg=DarkRed ctermbg=NONE
  highlight EndOfBuffer guibg=NONE ctermbg=NONE
endif
