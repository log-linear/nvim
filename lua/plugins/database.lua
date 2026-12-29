--================================== Database ==================================
-- vim-dadbod-completion is a library for blink.cmp (see plugins/completion.lua).
local map = require("utils").map

map({ "x", "n" }, "<Plug>(DBExe)", "db#op_exec()", { expr = true })
map({ "x", "n", "o" }, "<leader><CR>", "<Plug>(DBExe)", { desc = "dadbod: Run SQL code" })
map("n", "<leader>db", function()
  vim.ui.select(
    vim.g.dbnames,
    { prompt = "Select database:" },
    function(choice, idx)
      if choice then
        vim.w.db = vim.g.dburls[idx]
      else
        print("No choice selected.")
      end
    end
  )
end, { desc = "dadbod: Select a database" })
