" Change the active secreen
map <C-h> <C-w>h
map <C-j> <C-w>j
map <C-k> <C-w>k
map <C-l> <C-w>l

" Split screen
map <A-Right> <C-w>v
map <A-Down> <C-w>s

"NERD Tree (open/close file explorer and find)
	" Ctrl + e: Open file explorer.
	nmap <C-e> :NERDTreeToggle<CR>
	" Ctrl + e: Open file explorer with emphasis on current open file.
	nmap <C-A-e> :NERDTreeFind<CR>

" Make life more easy (save, exit file, select all, buffer navigation)
	" Ctrl + s: Save open file.
	nmap <C-s> :w<CR>
	" Alt + a: Just close file (ingore any change - No save!).
	nmap <A-a> :q!<CR>
	" Ctrl + ArrowUp: New tab.
	nmap <C-Up> :tabe<CR>
	" Ctrl + ArrowLeft: Navigate due the left tab.
	nmap <C-Left> :tabprevious<CR>
	" Ctrl + ArrowUp: Navigate due the Rigth tab.
	nmap <C-Right> :tabnext<CR>
	" Ctrl + ArrowDown: Close tab (because I don't use below tab.
	nmap <C-Down> :bd<CR>
	" Alt + u: Carry line Up.
	nmap <A-u> :m . -1<CR>
	" Alt + d: Carry line Down.
	nmap <A-d> :m . 1<CR>
	" Ctrl + a: Select all code.
	nnoremap <C-a> ggVG
	" Ctrl + i: Autoident all code.
	nnoremap <C-i> gg=G
	" Ctrl + F1: Open help window
	nnoremap ,h :call ShowKeymapsPopup() <CR>

" Open the teminal on horizontal
map <C-t> :hori term<CR>

