" Change the active secreen
noremap <C-h> <C-w>h
noremap <C-j> <C-w>j
noremap <C-k> <C-w>k
noremap <C-l> <C-w>l

" Split screen
noremap <A-Right> <C-w>v
noremap <A-Down> <C-w>s

"NERD Tree (open/close file explorer and find)
	" Ctrl + e: Open file explorer.
	nnoremap <C-e> :NERDTreeToggle<CR>
	" Ctrl + Alt + e: Open file explorer with emphasis on current open file.
	nnoremap <C-A-e> :NERDTreeFind<CR>

" Make life more easy (save, exit file, select all, buffer navigation)
	" Ctrl + s: Save open file.
	nnoremap <C-s> :w<CR>
	" Alt + a: Just close file (ingore any change - No save!).
	nnoremap <A-a> :q!<CR>
	" Ctrl + ArrowUp: New tab.
	nnoremap <C-Up> :tabe<CR>
	" Ctrl + ArrowLeft: Navigate due the left tab.
	nnoremap <C-Left> :tabprevious<CR>
	" Ctrl + ArrowRight: Navigate due the Rigth tab.
	nnoremap <C-Right> :tabnext<CR>
	" Ctrl + ArrowDown: Close tab (because I don't use below tab.
	nnoremap <C-Down> :bd<CR>
	" Alt + u: Carry line Up.
	nnoremap <A-u> :m . -1<CR>
	" Alt + d: Carry line Down.
	nnoremap <A-d> :m . 1<CR>
	" Ctrl + a: Select all code.
	nnoremap <C-a> ggVG
	" <leader>= (espaço + =): Autoident all code.
	" Antes era Ctrl + i, que no terminal costuma ser a mesma tecla que Tab
	" e bloqueava o Ctrl + i nativo (avançar na lista de saltos).
	nnoremap <leader>= gg=G

	" <leader>h (espaço + h): Abre o popup de ajuda/atalhos.
	" Antes era ",h" (sem nenhuma relação com o resto dos atalhos, que já
	" usa <leader> pra tudo - Telescope, CoC etc.) e o comentário dizia
	" "Ctrl + F1", que nunca foi o mapeamento de verdade. Padronizado.
	nnoremap <leader>h :call ShowKeymapsPopup()<CR>

" Open the teminal on horizontal
noremap <C-t> :hori term<CR>
