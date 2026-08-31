" --- CONFIGURATION SOURCES ---

" Plugins (Usually the first one to load the plugin manager)
source ~/.config/nvim/config/plugins.vim

" Global variables and environment settings
source ~/.config/nvim/config/globalsets.vim

" Color scheme configuration
source ~/.config/nvim/config/theme.vim

" Key mappings (shortcuts)
source ~/.config/nvim/config/keymaps.vim

" Auto Commands and events (e.g., AutoCmds)
source ~/.config/nvim/config/autocmd.vim

" --- SPECIFIC PLUGIN CONFIGURATIONS ---

" Status/tabline plugin configuration (e.g., vim-airline)
source ~/.config/nvim/config/airline.vim

" Linter/Fixer plugin configuration (e.g., ALE)
source ~/.config/nvim/config/ale.vim

" Autocomplete plugin configuration (e.g., CoC)
source ~/.config/nvim/config/cocconfig.vim

" Fuzzy finder plugin configuration (e.g., Telescope)
source ~/.config/nvim/config/telescope.vim

" Dashboard plugin configuration (Alpha-Nvim)
source ~/.config/nvim/config/alpha-nvim.vim

" Indent blankline configuration (e. g., IndentLine)
source ~/.config/nvim/config/identblankline.lua

" Hotline Miami score popup: recompensa visual (sem contador) ao usar
" comandos avancados do teclado (text objects, marcas, macros, regex,
" visual block).
source ~/.config/nvim/config/hotline.lua

" --- SHORTCUT HELPER POPUP WINDOW ---

" Popup window shotcut.
source ~/.config/nvim/config/popup.vim
