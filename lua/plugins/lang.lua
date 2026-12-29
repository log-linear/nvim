--======================= Language-specific configuration ======================

local map = require("utils").map

------------------------------------ R ----------------------------------------

require("r").setup({
  R_args = { "--quiet", "--no-save" },
  hook = {
    on_filetype = function()
      map("n", "<leader>tr", "<Plug>RStart", {})
      map("n", "<leader>ro", "<Plug>ROBToggle", {})
      map("n", "<leader>rv", "<Plug>RViewDFa", {})
    end,
  },
  user_maps_only = true,
  Rout_more_colors = false,
  esc_term = false,
  R_app = "radian",
  R_cmd = "R",
  csv_app = "terminal:vd",
})

---------------------------- Jupyter notebooks --------------------------------
require("jupytext").setup({})

--------------------------- Delimited files (csv/tsv) -------------------------
-- Previously loaded on `BufEnter *.[ct]sv`; now configured up front and the view
-- is still only attached to matching buffers.
require("csvview").setup()
vim.api.nvim_create_autocmd("BufEnter", {
  pattern = { "*.csv", "*.tsv" },
  callback = function(ev)
    require("csvview").enable(ev.buf)
  end,
})

