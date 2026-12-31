" ============================================================
" TELA DE ENTRADA (alpha-nvim)
" ============================================================
" Inspirada na legenda de um desenho técnico: projeto, revisão
" (branch do git), data e escala. Abaixo, ações, arquivos recentes e uma
" dica do dia tirada dos atalhos desta própria config.

lua << EOF

local alpha = require("alpha")

local LARGURA = 60    -- largura do bloco central, em colunas
local MAX_RECENTES = 5


-- ==========================================================
-- CORES (paleta do sonokai andromeda)
-- ==========================================================

local function definir_cores()
    local cor = vim.api.nvim_set_hl
    cor(0, "EntradaNome",   { fg = "#e1e3e4", bold = true })
    cor(0, "EntradaTexto",  { fg = "#e1e3e4" })
    cor(0, "EntradaAcento", { fg = "#6dcae8", bold = true })
    cor(0, "EntradaSuave",  { fg = "#8b90a8" })
end

definir_cores()

vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("EntradaCores", { clear = true }),
    callback = definir_cores,
})


-- ==========================================================
-- AUXILIARES
-- ==========================================================

local largura_de = vim.fn.strdisplaywidth

-- Corta (com reticências) ou completa com espaços até a largura exata.
local function ajustar(texto, largura)
    if largura_de(texto) > largura then
        while largura_de(texto) > largura - 1 do
            texto = vim.fn.strcharpart(texto, 0, vim.fn.strchars(texto) - 1)
        end
        texto = texto .. "…"
    end
    return texto .. string.rep(" ", largura - largura_de(texto))
end

-- Branch atual, lida direto do .git (sem chamar processo externo).
local function branch()
    local git = vim.fs.find(".git", { upward = true, path = vim.fn.getcwd() })[1]
    if not git then return "sem git" end
    local ok, linhas = pcall(vim.fn.readfile, git .. "/HEAD", "", 1)
    if not ok or not linhas[1] then return "git" end
    return linhas[1]:match("^ref: refs/heads/(.+)$") or linhas[1]:sub(1, 7)
end


-- ==========================================================
-- MARCA: um "N" em pixel art e a versão do Neovim
-- ==========================================================

local marca = {
    type = "text",
    val = {
        "███▄     ███",
        "█████▄   ███",
        "███ ▀██▄ ███",
        "███   ▀█████",
        "███     ▀███",
    },
    opts = { position = "center", hl = "EntradaNome" },
}

local v = vim.version()

local versao = {
    type = "text",
    val = string.format("Neovim %d.%d.%d", v.major, v.minor, v.patch),
    opts = { position = "center", hl = "EntradaAcento" },
}


-- ==========================================================
-- LEGENDA (o "selo" do desenho técnico)
-- ==========================================================

local function montar_legenda()
    local pasta = vim.fn.fnamemodify(vim.fn.getcwd(), ":~:t")
    local campos = {
        { "PROJETO", pasta ~= "" and pasta or "/", 19 },
        { "REVISÃO", branch(), 14 },
        { "DATA",    os.date("%d/%m/%Y"), 12 },
        { "ESCALA",  "1:1", 10 },
    }

    local topo, base, rotulos, valores = {}, {}, {}, {}
    for _, campo in ipairs(campos) do
        local rotulo, valor, largura = campo[1], campo[2], campo[3]
        topo[#topo + 1]       = string.rep("─", largura)
        base[#base + 1]       = string.rep("─", largura)
        rotulos[#rotulos + 1] = " " .. ajustar(rotulo, largura - 2) .. " "
        valores[#valores + 1] = " " .. ajustar(valor, largura - 2) .. " "
    end

    local linha_valores = "│" .. table.concat(valores, "│") .. "│"

    -- Valores em destaque; as barras verticais continuam suaves.
    local hl_valores = { { "EntradaSuave", 0, #linha_valores } }
    local col = #"│"
    for _, valor in ipairs(valores) do
        hl_valores[#hl_valores + 1] = { "EntradaTexto", col, col + #valor }
        col = col + #valor + #"│"
    end

    local linhas = {
        "┌" .. table.concat(topo, "┬") .. "┐",
        "│" .. table.concat(rotulos, "│") .. "│",
        linha_valores,
        "└" .. table.concat(base, "┴") .. "┘",
    }
    return linhas, {
        { { "EntradaSuave", 0, #linhas[1] } },
        { { "EntradaSuave", 0, #linhas[2] } },
        hl_valores,
        { { "EntradaSuave", 0, #linhas[4] } },
    }
end

local linhas_legenda, hl_legenda = montar_legenda()

local legenda = {
    type = "text",
    val = linhas_legenda,
    opts = { position = "center", hl = hl_legenda },
}


-- ==========================================================
-- BOTÕES
-- ==========================================================

local function botao(tecla, texto, acao, hl)
    return {
        type = "button",
        val = ajustar(texto, LARGURA - 3),
        on_press = acao,
        opts = {
            position = "center",
            width = LARGURA,
            cursor = 0,
            shortcut = tecla,
            align_shortcut = "right",
            hl = hl or "EntradaTexto",
            hl_shortcut = "EntradaAcento",
            keymap = { "n", tecla, acao, { noremap = true, silent = true, nowait = true } },
        },
    }
end

local function comando(cmd)
    return function() vim.cmd(cmd) end
end

local function titulo(texto)
    return {
        type = "text",
        val = ajustar(texto, LARGURA),
        opts = { position = "center", hl = "EntradaSuave" },
    }
end

local acoes = {
    type = "group",
    val = {
        titulo("AÇÕES"),
        botao("n", "  Novo arquivo",      comando("enew | startinsert")),
        botao("f", "  Buscar arquivo",    comando("Telescope find_files")),
        botao("r", "  Arquivos recentes", comando("Telescope oldfiles")),
        botao("g", "  Buscar texto",      comando("Telescope live_grep")),
        botao("c", "  Configuração",      comando("edit $MYVIMRC")),
        botao("q", "  Sair",              comando("qa")),
    },
}


-- ==========================================================
-- ARQUIVOS RECENTES (teclas 1 a 5)
-- ==========================================================

local function montar_recentes()
    local itens = {}
    for _, caminho in ipairs(vim.v.oldfiles) do
        if #itens >= MAX_RECENTES then break end
        local interno = caminho:find("/.git/", 1, true) or caminho:find("^%a+://")
        if not interno and vim.fn.filereadable(caminho) == 1 then
            -- Caminho longo é encurtado nas pastas: ~/p/nvim/init.vim
            local curto = vim.fn.fnamemodify(caminho, ":~")
            if largura_de(curto) > LARGURA - 6 then
                curto = vim.fn.pathshorten(curto)
            end
            itens[#itens + 1] = botao(
                tostring(#itens + 1),
                curto,
                function() vim.cmd("edit " .. vim.fn.fnameescape(caminho)) end
            )
        end
    end
    if #itens > 0 then
        table.insert(itens, 1, titulo("RECENTES"))
    end
    return itens
end

local recentes = { type = "group", val = montar_recentes() }


-- ==========================================================
-- DICA DO DIA
-- ==========================================================

local dicas = {
    "Ctrl+o volta para onde você estava; Ctrl+i avança",
    "gd vai para a definição; gr lista onde ela é usada",
    "Espaço f f abre um arquivo pelo nome",
    "Espaço f g procura um texto no projeto inteiro",
    "Espaço f b alterna entre os arquivos já abertos",
    'ci" troca o que está entre aspas; ci( entre parênteses',
    "ciw troca a palavra inteira sob o cursor",
    "O ponto (.) repete a última alteração",
    "Alt+→ divide a tela; Ctrl+h/j/k/l troca de painel",
    "Espaço r n renomeia o símbolo no projeto todo",
    "* procura a palavra sob o cursor; n vai à próxima",
    '"_dd apaga a linha sem mexer no que foi copiado',
    "K mostra a documentação do que está sob o cursor",
    "Espaço h abre o guia com todos os atalhos",
}

local dica = {
    type = "text",
    val = "Dica do dia: " .. dicas[tonumber(os.date("%j")) % #dicas + 1],
    opts = { position = "center", hl = "EntradaSuave" },
}


-- ==========================================================
-- MONTAGEM
-- ==========================================================

local function espaco(linhas)
    return { type = "padding", val = linhas }
end

local layout = { marca, espaco(1), versao, espaco(1), legenda, espaco(1), acoes }
local altura = #marca.val + 1 + 1 + 1 + #legenda.val + 1 + #acoes.val
if #recentes.val > 0 then
    vim.list_extend(layout, { espaco(1), recentes })
    altura = altura + 1 + #recentes.val
end
vim.list_extend(layout, { espaco(1), dica })
altura = altura + 2

-- Centraliza na vertical, recalculando quando a janela muda de tamanho.
table.insert(layout, 1, {
    type = "padding",
    val = function()
        return math.max(0, math.floor((vim.api.nvim_win_get_height(0) - altura) / 2))
    end,
})

alpha.setup({ layout = layout, opts = { margin = 0 } })

EOF
