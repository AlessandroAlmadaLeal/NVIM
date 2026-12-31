" ============================================================
" HOTLINE MIAMI — NEOVIM DASHBOARD
" ============================================================

" ============================================================
" PALETA NEON
" ============================================================

highlight AlphaHotPink guifg=#ff007f ctermfg=198 gui=bold
highlight AlphaCyan    guifg=#00f5ff ctermfg=51  gui=bold
highlight AlphaPurple  guifg=#bd93f9 ctermfg=141 gui=bold
highlight AlphaOrange  guifg=#ffb86c ctermfg=215 gui=bold
highlight AlphaYellow  guifg=#fff200 ctermfg=226 gui=bold


" ============================================================
" ALPHA DASHBOARD
" ============================================================

lua << EOF

local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")


-- ==========================================================
-- HEADER
-- ==========================================================

dashboard.section.header.val = {
    "", "", "", "", "",
    "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ",
    "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ",
    "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ",
    "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
    "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
    "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
}

dashboard.section.header.opts.hl = "Normal"


-- ==========================================================
-- BOTÕES
-- ==========================================================

dashboard.section.buttons.val = {
    dashboard.button(
        "n",
        "  Novo arquivo",
        ":ene <BAR> startinsert <CR>"
    ),

    dashboard.button(
        "f",
        "  Buscar arquivo",
        ":Telescope find_files <CR>"
    ),

    dashboard.button(
        "r",
        "  Arquivos recentes",
        ":Telescope oldfiles <CR>"
    ),

    dashboard.button(
        "g",
        "  Buscar texto",
        ":Telescope live_grep <CR>"
    ),

    dashboard.button(
        "c",
        "  Configuração",
        ":e $MYVIMRC <CR>"
    ),

    dashboard.button(
        "q",
        "  Sair",
        ":qa<CR>"
    ),
}

dashboard.section.buttons.opts.hl = "AlphaCyan"

for _, button in ipairs(dashboard.section.buttons.val) do
    button.opts.hl_shortcut = "AlphaPurple"
end


-- ==========================================================
-- FOOTER
-- ==========================================================

dashboard.section.footer.val = {
    "",
    "Do you like hurting other people?",
}

dashboard.section.footer.opts.hl = "AlphaOrange"


-- ==========================================================
-- SETUP
-- ==========================================================

alpha.setup(dashboard.opts)


-- ==========================================================
-- CONFIGURAÇÃO DO GRADIENTE
-- ==========================================================

local gradient = {
    "#ff007f", -- 01 Pink
    "#ff1493", -- 02 Hot Pink
    "#ff2db2", -- 03 Magenta
    "#e85acb", -- 04 Pink Purple
    "#d16fe2", -- 05 Purple Pink
    "#bd93f9", -- 06 Purple
    "#a68cf5", -- 07 Purple Blue
    "#8c91ef", -- 08 Violet Blue
    "#7299e8", -- 09 Blue
    "#5aa2e5", -- 10 Blue Cyan
    "#42addf", -- 11 Cyan Blue
    "#29b8dc", -- 12 Cyan
    "#14cde0", -- 13 Bright Cyan
    "#00dcec", -- 14 Cyan
    "#00eaf5", -- 15 Bright Cyan
    "#00f5ff", -- 16 Electric Cyan
}


-- ==========================================================
-- HEX → RGB
-- ==========================================================

local function hex_to_rgb(hex)

    return
        tonumber(hex:sub(2, 3), 16),
        tonumber(hex:sub(4, 5), 16),
        tonumber(hex:sub(6, 7), 16)
end


-- ==========================================================
-- RGB → HEX
-- ==========================================================

local function rgb_to_hex(r, g, b)

    return string.format(
        "#%02x%02x%02x",
        math.floor(r + 0.5),
        math.floor(g + 0.5),
        math.floor(b + 0.5)
    )
end


-- ==========================================================
-- INTERPOLAÇÃO
-- ==========================================================

local function interpolate(c1, c2, t)

    local r1, g1, b1 = hex_to_rgb(c1)
    local r2, g2, b2 = hex_to_rgb(c2)

    return rgb_to_hex(
        r1 + (r2 - r1) * t,
        g1 + (g2 - g1) * t,
        b1 + (b2 - b1) * t
    )
end


-- ==========================================================
-- RETORNA COR DO GRADIENTE
-- ==========================================================

local function gradient_color(position)

    position = position % 1

    local segments = #gradient - 1
    local scaled = position * segments

    local index = math.floor(scaled) + 1
    local fraction = scaled - math.floor(scaled)

    if index >= #gradient then
        return gradient[#gradient]
    end

    return interpolate(
        gradient[index],
        gradient[index + 1],
        fraction
    )
end


-- ==========================================================
-- CRIA OS HIGHLIGHTS
-- ==========================================================

local HIGHLIGHT_COUNT = 32

local highlight_groups = {}

for i = 0, HIGHLIGHT_COUNT - 1 do

    local group =
        "HotlineGradient" .. i

    highlight_groups[i] = group

    vim.api.nvim_set_hl(
        0,
        group,
        {
            fg = gradient_color(
                i / (HIGHLIGHT_COUNT - 1)
            ),

            bold = true,
        }
    )
end


-- ==========================================================
-- UTF-8
-- ==========================================================
--
-- Retorna os caracteres individualmente.
--
-- start_col/end_col são BYTE OFFSETS,
-- que é exatamente o formato esperado pelo Alpha.
--
-- ==========================================================

local function utf8_characters(line)

    local result = {}

    local byte_col = 0

    for char in line:gmatch(
        "[%z\1-\127\194-\244][\128-\191]*"
    ) do

        local start_col = byte_col
        local end_col = byte_col + #char

        result[#result + 1] = {
            char = char,
            start_col = start_col,
            end_col = end_col,
        }

        byte_col = end_col
    end

    return result
end


-- ==========================================================
-- CONSTRÓI O HIGHLIGHT DE UMA LINHA
-- ==========================================================

local function build_line_highlights(
    line,
    line_index,
    offset
)

    local highlights = {}

    local chars = utf8_characters(line)

    for char_index, char in ipairs(chars) do

        -- Espaços continuam sem cor.
        if char.char ~= " " then

            -- ============================================
            -- POSIÇÃO DIAGONAL
            -- ============================================

            local diagonal =
                char_index
                + (line_index - 1) * 5
                - offset


            -- ============================================
            -- COMPRIMENTO DA ONDA
            -- ============================================

            local wave_length = 100


            -- ============================================
            -- NORMALIZA 0..1
            -- ============================================

            local position =
                (diagonal % wave_length)
                / wave_length


            -- ============================================
            -- ESCOLHE UMA DAS CORES
            -- ============================================

            local color_index =
                math.floor(
                    position * (HIGHLIGHT_COUNT - 1)
                )


            if color_index < 0 then
                color_index = 0
            end

            if color_index >= HIGHLIGHT_COUNT then
                color_index =
                    HIGHLIGHT_COUNT - 1
            end


            -- ============================================
            -- FORMATO:
            --
            -- { "Highlight", start_byte, end_byte }
            -- ============================================

            highlights[#highlights + 1] = {
                highlight_groups[color_index],
                char.start_col,
                char.end_col,
            }
        end
    end

    return highlights
end


-- ==========================================================
-- CONSTRÓI O HIGHLIGHT COMPLETO DO HEADER
-- ==========================================================

local function build_header_highlights(offset)

    local result = {}

    local header =
        dashboard.section.header.val


    for line_index, line in ipairs(header) do

        local line_highlights =
            build_line_highlights(
                line,
                line_index,
                offset
            )


        -- ------------------------------------------------
        -- Muito importante:
        --
        -- nunca deixa a entrada vazia.
        --
        -- O alpha-nvim interpreta uma tabela
        -- vazia como um formato diferente.
        -- ------------------------------------------------

        if #line_highlights == 0 then

            line_highlights = {
                {
                    "Normal",
                    0,
                    0,
                }
            }
        end


        result[#result + 1] =
            line_highlights
    end


    return result
end


-- ==========================================================
-- TIMER
-- ==========================================================

if _G.hotline_gradient_timer then

    _G.hotline_gradient_timer:stop()

    _G.hotline_gradient_timer = nil
end


-- ==========================================================
-- ESTADO
-- ==========================================================

_G.hotline_gradient_offset = 0


-- ==========================================================
-- ANIMAÇÃO
-- ==========================================================

local function animate_gradient()

    -- ------------------------------------------------------
    -- Verifica se ainda estamos no Alpha.
    -- ------------------------------------------------------

    if vim.bo.filetype ~= "alpha" then

        _G.hotline_gradient_timer = nil

        return
    end


    -- ------------------------------------------------------
    -- Atualiza o header.
    -- ------------------------------------------------------

    dashboard.section.header.opts.hl =
        build_header_highlights(
            _G.hotline_gradient_offset
        )


    -- ------------------------------------------------------
    -- Alpha redesenha usando seu próprio mecanismo.
    -- ------------------------------------------------------

    alpha.redraw()


    -- ------------------------------------------------------
    -- Move a diagonal.
    -- ------------------------------------------------------

    _G.hotline_gradient_offset =
        _G.hotline_gradient_offset + 1


    if _G.hotline_gradient_offset >= 100 then

        _G.hotline_gradient_offset = 0
    end


    -- ------------------------------------------------------
    -- Próximo frame.
    -- ------------------------------------------------------

    _G.hotline_gradient_timer =
        vim.defer_fn(
            animate_gradient,
            30
        )
end


-- ==========================================================
-- INICIA A ANIMAÇÃO
-- ==========================================================

_G.hotline_gradient_timer =
    vim.defer_fn(
        animate_gradient,
        100
    )

EOF