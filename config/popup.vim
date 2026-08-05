" =================================================================
" POPUP DE ATALHOS NATIVO (.vim) - PAGINADO, PRETO E COLORIDO
" =================================================================

let s:current_page = 1

function! s:GetPopupPages(page_num)
    if a:page_num == 1
        return [
            \ "╔══════════════════════════════════════════════════════════════════════════════╗",
            \ "║                 GUIA RÁPIDO DE ATALHOS & DICAS [Página 1/3]                  ║",
            \ "╚══════════════════════════════════════════════════════════════════════════════╝",
            \ "",
            \ " ── [ 1. TECLA LEADER ] ────────────────────────────────────────────────────── ",
            \ "    • Padrão do Neovim : Barra invertida (\)",
            \ "    • Dica de Ouro     : Defina 'let mapleader = \" \"' no globalsets.vim",
            \ "",
            \ " ── [ 2. GERENCIAMENTO DE ARQUIVOS ] ───────────────────────────────────────── ",
            \ "    Ctrl + e             → Abrir / Fechar NERDTree",
            \ "    Ctrl + Alt + e       → Focar arquivo atual no NERDTree",
            \ "    <leader>ff           → Buscar arquivos (Telescope)",
            \ "    <leader>fg           → Buscar conteúdo/texto nos arquivos",
            \ "    <leader>fb           → Listar buffers abertos",
            \ "",
            \ "──────────────────────────────────────────────────────────────────────────────",
            \ "     [ Pressione 'l' ou TAB para Próxima | 'q' ou ESC para Fechar ]            "
            \ ]
    elseif a:page_num == 2
        return [
            \ "╔══════════════════════════════════════════════════════════════════════════════╗",
            \ "║                 GUIA RÁPIDO DE ATALHOS & DICAS [Página 2/3]                  ║",
            \ "╚══════════════════════════════════════════════════════════════════════════════╝",
            \ "",
            \ " ── [ 3. NAVEGAÇÃO DE SPLITS & ABAS ] ──────────────────────────────────────── ",
            \ "    Ctrl + h/j/k/l       → Mover entre os painéis",
            \ "    Alt + Direita/Baixo  → Dividir tela (Vertical / Horizontal)",
            \ "    Ctrl + Up / Down     → Nova aba / Fechar aba atual (bd)",
            \ "    Ctrl + Left/Right    → Alternar entre a aba anterior / próxima",
            \ "",
            \ " ── [ 4. EDIÇÃO E PRODUTIVIDADE ] ──────────────────────────────────────────── ",
            \ "    Ctrl + s             → Salvar arquivo",
            \ "    Alt + a              → Sair sem salvar (q!)",
            \ "    Alt + u / Alt + d    → Mover linha atual para Cima / Baixo",
            \ "    Ctrl + a             → Selecionar todo o código",
            \ "    Ctrl + i             → Reindentar todo o código (gg=G)",
            \ "    Ctrl + t             → Abrir terminal horizontal",
            \ "",
            \ "──────────────────────────────────────────────────────────────────────────────",
            \ " [ Pressione 'h' p/ Anterior | 'l' ou TAB p/ Próxima | 'q' ou ESC p/ Fechar ]  "
            \ ]
    else
        return [
            \ "╔══════════════════════════════════════════════════════════════════════════════╗",
            \ "║                 GUIA RÁPIDO DE ATALHOS & DICAS [Página 3/3]                  ║",
            \ "╚══════════════════════════════════════════════════════════════════════════════╝",
            \ "",
            \ " ── [ 5. COMANDOS CLÁSSICOS DO VIM ] ───────────────────────────────────────── ",
            \ "    yy / p               → Copiar (Yank) linha / Colar (Paste)",
            \ "    dd / x               → Deletar linha / Deletar caractere",
            \ "    u / Ctrl + r         → Desfazer (Undo) / Refazer (Redo)",
            \ "    ciw / diw            → Alterar / Deletar palavra inteira (Change Inside Word)",
            \ "    qa ... q             → Gravar macro no registrador 'a' (Q para rodar @a)",
            \ "",
            \ " ── [ 6. BUSCA COM REGEX (NATIVO) ] ────────────────────────────────────────── ",
            \ "    /termo               → Pesquisa simples por 'termo'",
            \ "    /\\v<palavra>         → Busca exata por palavra inteira (ignora sub-strings)",
            \ "    /\\v(foo|bar)         → Busca condicional (encontra 'foo' OU 'bar')",
            \ "    /\\d+                 → Localiza sequências numéricas (Digits)",
            \ "    :%s/antigo/novo/g    → Substituir 'antigo' por 'novo' no arquivo todo",
            \ "",
            \ "──────────────────────────────────────────────────────────────────────────────",
            \ "     [ Pressione 'h' ou S-TAB para Anterior | 'q' ou ESC para Fechar ]         "
            \ ]
    endif
endfunction

" Função inteligente que recolore os títulos não importa a página
function! s:ApplyHighlights(buf)
    let l:ns = nvim_create_namespace('KeymapsPopupColors')
    call nvim_buf_clear_namespace(a:buf, l:ns, 0, -1)
    
    " Pinta as 3 primeiras linhas (Cabeçalho)
    call nvim_buf_add_highlight(a:buf, l:ns, 'Title', 0, 0, -1)
    call nvim_buf_add_highlight(a:buf, l:ns, 'Title', 1, 0, -1)
    call nvim_buf_add_highlight(a:buf, l:ns, 'Title', 2, 0, -1)
    
    " Lê todas as linhas do buffer atual
    let l:lines = nvim_buf_get_lines(a:buf, 0, -1, v:false)
    let l:idx = 0
    
    " Procura os títulos de seção e pinta de azul/destaque (Directory)
    for l:line in l:lines
        if l:line =~ '^ ── \['
            call nvim_buf_add_highlight(a:buf, l:ns, 'Directory', l:idx, 0, -1)
        endif
        let l:idx += 1
    endfor
endfunction

function! UpdatePopupPage(win, buf, page)
    let l:lines = s:GetPopupPages(a:page)
    call nvim_buf_set_lines(a:buf, 0, -1, v:true, l:lines)
    call s:ApplyHighlights(a:buf)
endfunction

function! ShowKeymapsPopup()
    let s:current_page = 1
    let l:lines = s:GetPopupPages(s:current_page)

    let l:width = 82
    let l:height = len(l:lines) + 5
    let l:row = (&lines - l:height) / 2
    let l:col = (&columns - l:width) / 2

    let l:opts = {
        \ 'relative': 'editor',
        \ 'row': l:row,
        \ 'col': l:col,
        \ 'width': l:width,
        \ 'height': l:height,
        \ 'style': 'minimal',
        \ 'border': 'none'
        \ }

    let l:buf = nvim_create_buf(v:false, v:true)
    call nvim_buf_set_lines(l:buf, 0, -1, v:true, l:lines)
    let l:win = nvim_open_win(l:buf, v:true, l:opts)

    " Fundo preto absoluto e texto claro
    highlight! NvimPopupBlackBg guibg=#000000 guifg=#e2e2e2
    call setwinvar(l:win, '&winhl', 'Normal:NvimPopupBlackBg')

    " Aplica as cores na primeira abertura
    call s:ApplyHighlights(l:buf)

    " Mapeamentos internos do popup
    call nvim_buf_set_keymap(l:buf, 'n', 'l', '<cmd>call <SID>ChangePage(1, ' . l:win . ', ' . l:buf . ')<CR>', { 'silent': v:true })
    call nvim_buf_set_keymap(l:buf, 'n', '<Tab>', '<cmd>call <SID>ChangePage(1, ' . l:win . ', ' . l:buf . ')<CR>', { 'silent': v:true })
    call nvim_buf_set_keymap(l:buf, 'n', 'h', '<cmd>call <SID>ChangePage(-1, ' . l:win . ', ' . l:buf . ')<CR>', { 'silent': v:true })
    call nvim_buf_set_keymap(l:buf, 'n', '<S-Tab>', '<cmd>call <SID>ChangePage(-1, ' . l:win . ', ' . l:buf . ')<CR>', { 'silent': v:true })
    call nvim_buf_set_keymap(l:buf, 'n', '<CR>', '<cmd>close<CR>', { 'silent': v:true })
    call nvim_buf_set_keymap(l:buf, 'n', '<Esc>', '<cmd>close<CR>', { 'silent': v:true })
    call nvim_buf_set_keymap(l:buf, 'n', 'q', '<cmd>close<CR>', { 'silent': v:true })
endfunction

function! s:ChangePage(direction, win, buf)
    let s:current_page += a:direction
    if s:current_page > 3
        let s:current_page = 1
    elseif s:current_page < 1
        let s:current_page = 3
    endif
    call UpdatePopupPage(a:win, a:buf, s:current_page)
endfunction