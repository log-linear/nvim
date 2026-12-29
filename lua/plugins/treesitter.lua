--=============================== Treesitter ===================================
-- `vim.g.no_plugin_maps` (set in the manifest) turns off the built-in ftplugin
-- mappings so the text-object maps below do not collide with them.

local map = require("utils").map

-- nvim-treesitter itself needs no setup() call on the `main` branch; parsers are
-- installed with `:TSInstall` and refreshed by `:TSUpdate` (wired to
-- `:packupdate` in lua/plugins/init.lua).

------------------------------- Text objects ----------------------------------

require("nvim-treesitter-textobjects").setup({
  select = {
    lookahead = true,
    selection_modes = {
      ["@parameter.outer"] = "v", -- charwise
      ["@function.outer"] = "V", -- linewise
      -- ["@class.outer"] = "<c-v>", -- blockwise
    },
  },
  move = {
    set_jumps = true, -- whether to set jumps in the jumplist
  },
})

local select = require("nvim-treesitter-textobjects.select")
local move = require("nvim-treesitter-textobjects.move")

map({ "x", "o" }, "af", function() select.select_textobject("@function.outer", "textobjects") end, { desc = "TS: Select outer part of a function region" })
map({ "x", "o" }, "if", function() select.select_textobject("@function.inner", "textobjects") end, { desc = "TS: Select inner part of a function region" })
map({ "x", "o" }, "ac", function() select.select_textobject("@class.outer", "textobjects") end, { desc = "TS: Select outer part of a class region" })
map({ "x", "o" }, "ic", function() select.select_textobject("@class.inner", "textobjects") end, { desc = "TS: Select inner part of a class region" })
map({ "x", "o" }, "ab", function() select.select_textobject("@block.outer", "textobjects") end, { desc = "TS: Select outer part of a block region" })
map({ "x", "o" }, "ib", function() select.select_textobject("@block.inner", "textobjects") end, { desc = "TS: Select inner part of a block region" })

map({ "n", "x", "o" }, "]f", function() move.goto_next_start("@function.outer", "textobjects") end, { desc = "TS: Next function start" })
map({ "n", "x", "o" }, "]]", function() move.goto_next_start("@class.outer", "textobjects") end, { desc = "TS: Next class start" })
map({ "n", "x", "o" }, "]c", function() move.goto_next_start("@class.outer", "textobjects") end, { desc = "TS: Next class start" })
map({ "n", "x", "o" }, "]b", function() move.goto_next_start("@block.outer", "textobjects") end, { desc = "TS: Next block start" })

map({ "n", "x", "o" }, "]F", function() move.goto_next_end("@function.outer", "textobjects") end, { desc = "TS: Next function" })
map({ "n", "x", "o" }, "][", function() move.goto_next_end("@class.outer", "textobjects") end, { desc = "TS: Next class" })
map({ "n", "x", "o" }, "]C", function() move.goto_next_end("@class.outer", "textobjects") end, { desc = "TS: Next class" })
map({ "n", "x", "o" }, "]B", function() move.goto_next_end("@block.outer", "textobjects") end, { desc = "TS: Next bloc" })

map({ "n", "x", "o" }, "[f", function() move.goto_previous_start("@function.outer", "textobjects") end, { desc = "TS: Previous function start" })
map({ "n", "x", "o" }, "[[", function() move.goto_previous_start("@class.outer", "textobjects") end, { desc = "TS: Previous class start" })
map({ "n", "x", "o" }, "[c", function() move.goto_previous_start("@class.outer", "textobjects") end, { desc = "TS: Previous class start" })
map({ "n", "x", "o" }, "[b", function() move.goto_previous_start("@block.outer", "textobjects") end, { desc = "TS: Previous block start" })

map({ "n", "x", "o" }, "[F", function() move.goto_previous_end("@function.outer", "textobjects") end, { desc = "TS: Previous function end" })
map({ "n", "x", "o" }, "[]", function() move.goto_previous_end("@class.outer", "textobjects") end, { desc = "TS: Previous class end" })
map({ "n", "x", "o" }, "[C", function() move.goto_previous_end("@class.outer", "textobjects") end, { desc = "TS: Previous class end" })
map({ "n", "x", "o" }, "[B", function() move.goto_previous_end("@block.outer", "textobjects") end, { desc = "TS: Previous block end" })

------------------------------ Sticky context ---------------------------------
require("treesitter-context").setup({
  multiline_threshold = 1,
  mode = "topline",
})

--------------------------- DAP REPL highlighting -----------------------------
require("nvim-dap-repl-highlights").setup()

