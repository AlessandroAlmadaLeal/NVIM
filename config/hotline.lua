-- =================================================================
-- HOTLINE MIAMI SCORE POPUP
-- =================================================================
-- Mostra um popup transiente (canto superior direito, estilo HUD de
-- jogo) toda vez que voce usa um comando "avancado" do teclado.
-- Nao guarda pontuacao acumulada de proposito (pedido explicito) - e
-- so um reforco visual/gamificado pra te lembrar que voce ta usando
-- o editor de verdade em vez do mouse.
--
-- Escopo reduzido de proposito a 3 tiers (texto objects, marcas
-- basicas, macros) - "minimo bem feito" em vez de muita coisa com
-- comandos que outros plugins (ex: vim-polyglot) sobrescrevem por
-- filetype, como aconteceu com o "%" na primeira versao.

_G.Hotline = _G.Hotline or {}

local tiers = {
  [1] = { pts = 10, label = 'TEXT OBJECT',   bg = '#9ed06c' }, -- green
  [2] = { pts = 20, label = 'SALTO / MARCA', bg = '#6dcae8' }, -- blue
  [3] = { pts = 30, label = 'MACRO',         bg = '#edc763' }, -- yellow
}

local win, buf, pending_timer
local generation = 0 -- protege contra popups sobrepostos (gatilhos rapidos em sequencia)

local function close_popup()
  if win and vim.api.nvim_win_is_valid(win) then
    pcall(vim.api.nvim_win_close, win, true)
  end
  win = nil
end

-- Clareia uma cor hex em direcao ao branco (factor 0 = cor original,
-- 1 = branco puro). Usado pra piscar SEM sair da familia de cor do
-- tier (ex: tier verde pisca entre verde escuro e verde claro, nunca
-- vira outra cor).
local function lighten(hex, factor)
  local r = tonumber(hex:sub(2, 3), 16)
  local g = tonumber(hex:sub(4, 5), 16)
  local b = tonumber(hex:sub(6, 7), 16)
  r = math.floor(r + (255 - r) * factor)
  g = math.floor(g + (255 - g) * factor)
  b = math.floor(b + (255 - b) * factor)
  return string.format('#%02x%02x%02x', r, g, b)
end

-- Hotline.score(tier): dispara o popup pro tier (1 a 3) definido acima,
-- piscando entre a cor base e uma versao mais clara dela antes de fechar.
function Hotline.score(tier)
  local t = tiers[tier]
  if not t then return end

  generation = generation + 1
  local my_gen = generation

  if pending_timer then
    -- vim.defer_fn ja fecha o handle sozinho quando o callback dispara;
    -- se voce triggerar um novo score() logo depois do pisca-pisca
    -- anterior ter terminado, esse handle antigo ja veio fechado, e
    -- chamar :close() de novo nele explode ("handle is already
    -- closing"). is_closing() evita isso, e o pcall e uma rede de
    -- seguranca extra.
    pcall(function()
      if not pending_timer:is_closing() then
        pending_timer:stop()
        pending_timer:close()
      end
    end)
    pending_timer = nil
  end
  close_popup()

  local text = string.format(' +%d %s ', t.pts, t.label)
  local width = vim.fn.strdisplaywidth(text)

  buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, { text })

  win = vim.api.nvim_open_win(buf, false, {
    relative = 'editor',
    row = 1,
    col = vim.o.columns - width - 2,
    width = width,
    height = 1,
    style = 'minimal',
    border = 'none',
    focusable = false,
    zindex = 300,
  })

  local hl_group = 'HotlineScoreTier' .. tostring(tier)
  vim.api.nvim_win_set_option(win, 'winhl', 'Normal:' .. hl_group)

  -- Sequencia de "frames" do pisca-pisca: alterna cor base e clara 3x,
  -- e finaliza descansando na cor base antes de fechar.
  local bright = lighten(t.bg, 0.55)
  local frames = { t.bg, bright, t.bg, bright, t.bg, bright, t.bg }
  local flash_interval = 90 -- ms entre cada frame
  local hold_after = 1370   -- ms parado na cor final antes de fechar (~2s no total, com o pisca-pisca)

  local function paint(color)
    vim.api.nvim_set_hl(0, hl_group, { fg = '#181a1c', bg = color, bold = true })
  end

  local function step(i)
    if my_gen ~= generation or not (win and vim.api.nvim_win_is_valid(win)) then
      return
    end
    paint(frames[i])
    if i < #frames then
      pending_timer = vim.defer_fn(function() step(i + 1) end, flash_interval)
    else
      pending_timer = vim.defer_fn(function()
        if my_gen == generation then close_popup() end
      end, hold_after)
    end
  end

  step(1)
end

-- -----------------------------------------------------------------
-- Tier 1 - Text objects (10 pts) - CONFIRMADO FUNCIONANDO
-- Mapeamento nnoremap: mostra o popup e emenda a sequencia real logo
-- em seguida (o 'noremap' garante que essa sequencia final executa o
-- comportamento nativo do Vim, sem recair de novo nesse mesmo mapa).
-- -----------------------------------------------------------------
local text_objects = { 'ci"', "ci'", 'ci(', 'ci{', 'da(', 'da{', 'da[', 'yi"', 'yaw' }
for _, combo in ipairs(text_objects) do
  vim.keymap.set('n', combo, '<Cmd>lua Hotline.score(1)<CR>' .. combo, { noremap = true, silent = true })
end

-- -----------------------------------------------------------------
-- Tier 2 - Marcas basicas (20 pts)
-- So backtick e apostrofo (jump pra marca). Removidos desta versao:
-- "%" (o vim-polyglot sobrescreve esse mapeamento por filetype, entao
-- nossa versao global nunca era usada de fato) e Ctrl-o/Ctrl-i
-- (deixados de fora pra manter o escopo minimo, como pedido).
-- -----------------------------------------------------------------
vim.keymap.set('n', '`', '<Cmd>lua Hotline.score(2)<CR>`', { noremap = true, silent = true })
vim.keymap.set('n', "'", "<Cmd>lua Hotline.score(2)<CR>'", { noremap = true, silent = true })

-- -----------------------------------------------------------------
-- Tier 3 - Macros (30 pts)
-- Gravar: usa o autocmd nativo RecordingEnter (dispara exatamente
-- quando "qa" comeca a gravar) em vez de remapear "q" na mao - "q"
-- tem comportamento condicional (inicia/para gravacao) e remapear
-- direto arriscava quebrar esse toggle.
-- Rodar macro (@a / @@): "@" e tecla de prefixo, mesma logica do
-- backtick/apostrofo acima.
-- -----------------------------------------------------------------
vim.api.nvim_create_autocmd('RecordingEnter', {
  desc = 'Hotline: pontua ao comecar a gravar uma macro',
  callback = function() Hotline.score(3) end,
})
vim.keymap.set('n', '@', '<Cmd>lua Hotline.score(3)<CR>@', { noremap = true, silent = true })
