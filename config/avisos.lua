-- =================================================================
-- AVISOS
-- =================================================================
-- Balão discreto no canto superior direito, por 2 segundos, só quando há
-- algo que vale a pena saber:
--   * começou ou terminou a gravação de uma macro (o "q" é fácil de
--     apertar sem querer)
--   * o arquivo mudou fora do Nvim e foi recarregado
--   * o arquivo aberto é somente leitura
--   * falta o programa que liga o Nvim ao clipboard do sistema

local DURACAO = 2000 -- ms na tela

local janela
local geracao = 0 -- um aviso novo substitui o anterior e reinicia a contagem

local function definir_cores()
  vim.api.nvim_set_hl(0, 'Aviso', { fg = '#e1e3e4', bg = '#333648' })
  vim.api.nvim_set_hl(0, 'AvisoBorda', { fg = '#6dcae8', bg = '#333648' })
end

local function fechar()
  if janela and vim.api.nvim_win_is_valid(janela) then
    pcall(vim.api.nvim_win_close, janela, true)
  end
  janela = nil
end

local function avisar(texto)
  geracao = geracao + 1
  local minha = geracao
  fechar()

  texto = ' ' .. texto .. ' '
  local largura = math.min(vim.fn.strdisplaywidth(texto), vim.o.columns - 4)
  local buf = vim.api.nvim_create_buf(false, true)
  vim.bo[buf].bufhidden = 'wipe'
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, { texto })

  janela = vim.api.nvim_open_win(buf, false, {
    relative = 'editor',
    anchor = 'NE',
    row = 1,
    col = vim.o.columns - 1,
    width = largura,
    height = 1,
    style = 'minimal',
    border = { '', '', '', '', '', '', '', { '▎', 'AvisoBorda' } }, -- só um filete à esquerda
    focusable = false,
    noautocmd = true,
    zindex = 300,
  })
  vim.wo[janela].winhighlight = 'Normal:Aviso,NormalFloat:Aviso'

  vim.defer_fn(function()
    if minha == geracao then fechar() end
  end, DURACAO)
end

definir_cores()

local grupo = vim.api.nvim_create_augroup('Avisos', { clear = true })

local function ao(evento, callback)
  vim.api.nvim_create_autocmd(evento, { group = grupo, callback = callback })
end

ao('ColorScheme', definir_cores)

ao('RecordingEnter', function()
  avisar('Gravando macro em "' .. vim.fn.reg_recording() .. '" · q encerra')
end)

ao('RecordingLeave', function()
  local reg = vim.v.event.regname
  if vim.v.event.regcontents == '' then
    avisar('Gravação encerrada, macro vazia')
  else
    avisar('Macro gravada · @' .. reg .. ' executa')
  end
end)

ao('FileChangedShellPost', function(ev)
  avisar(vim.fn.fnamemodify(ev.file, ':t') .. ' mudou fora do Nvim e foi recarregado')
end)

ao('BufReadPost', function(ev)
  -- Adiado: a ajuda e outras telas internas só se identificam depois da leitura.
  vim.schedule(function()
    if vim.api.nvim_buf_is_valid(ev.buf)
        and vim.bo[ev.buf].buftype == ''
        and vim.bo[ev.buf].readonly
        and vim.api.nvim_get_current_buf() == ev.buf then
      avisar('Arquivo somente leitura')
    end
  end)
end)

ao('VimEnter', function()
  if vim.fn.has('clipboard') == 0 then
    local pacote = vim.env.WAYLAND_DISPLAY and 'wl-clipboard' or 'xclip'
    avisar('Clipboard do sistema indisponível · instale ' .. pacote)
  end
end)
