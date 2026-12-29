--================================ Editing ====================================

local map = require("utils").map

------------------------------ Text alignment ----------------------------------
-- Operator-pending / visual alignment. <Plug> targets resolve when the keys are
-- typed, so these can be defined before the plugin's own script is sourced.

map("n", "ga", "<Plug>(EasyAlign)", { desc = "vim-easy-align: Align operator" })
map("x", "ga", "<Plug>(EasyAlign)", { desc = "vim-easy-align: Visual mode alignment" })

------------------------- Auto-closing text pairs ------------------------------
require("nvim-autopairs").setup({})
map("n", "]p", ":lua require('nvim-autopairs').enable()<CR>", { desc = "Autopairs: Enable" })
map("n", "[p", ":lua require('nvim-autopairs').disable()<CR>", { desc = "Autopairs: Disable" })

-------------------------- Auto-closing tag pairs -----------------------------
require("nvim-ts-autotag").setup({})

-------------------------- Edit files in a buffer ----------------------------
require("oil").setup()

-------------------------------- Split-join ----------------------------------
require("mini.splitjoin").setup({
  mappings = { toggle = "gs" },
})

-- snacks.nvim (quickfile/bigfile, and the `SnacksIndent*` highlight links) is
-- configured once in ui.lua.

