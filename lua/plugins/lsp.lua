--=================================== LSP ======================================
-- nvim-lspconfig and b0o/schemastore.nvim only need to be on the 'runtimepath';
-- servers themselves are enabled from lua/lsp.lua with the built-in
-- `vim.lsp.enable()`/`vim.lsp.config()` API.

local map = require("utils").map

-------------------------- Embedded LSP support -------------------------------

require("otter").setup({})
map("n", "<leader>ot", ":lua require'otter'.activate()<CR>", { desc = "Otter.nvim: Enable nested LSP" })

---------------------------- LSP reference nav --------------------------------
-- snacks.words is enabled in ui.lua.
map("n", "]r", ":lua Snacks.words.jump(1, false)<CR>", { desc = "Next reference" })
map("n", "[r", ":lua Snacks.words.jump(-1, false)<CR>", { desc = "Previous reference" })

-- hlargs.nvim (arg highlighting) is not installed. It was disabled here, with
-- this palette left behind for reference:
--   fg = { "#7b2f00", "#003fa8", "#dc0019", "#1e79ce", "#a53400", "#004e73",
--          "#007c30", "#930091", "#558500", "#e42358", "#005c0e", "#b8005a",
--          "#5c799e", "#a46a1c", "#87005b", "#c55d00" }

