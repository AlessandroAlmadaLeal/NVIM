local highlight = {"JackOlantern"}
local hooks = require "ibl.hooks"

hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
vim.api.nvim_set_hl(0, "JackOlantern", { fg = "#fa5d02" })
end)

require("ibl").setup { indent = { highlight = highlight } }
