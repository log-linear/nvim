--=================================== UI =======================================
local m = require("functions")
local utils = require("utils")
local map = utils.map

-- Highlight groups snacks.nvim expects from indent guides.
vim.cmd[[highlight! link SnacksIndent IblIndent]]
vim.cmd[[highlight! link SnacksIndentScope IblScope]]

-- No minimap in file-explorer buffers.
local f = function(args) vim.b[args.buf].minimap_disable = true end
vim.api.nvim_create_autocmd("Filetype", { pattern = { "NvimTree", "oil" }, callback = f })

--------------------------------- snacks.nvim ----------------------------------
-- Configured in one place: snacks.nvim warns if setup() is called twice, so the
-- settings that used to be spread over fuzzy_find/development/lsp/editing/ui are
-- merged here (deep extend, same effective table).
require("snacks").setup({
  -- from editing.lua
  quickfile = { enabled = true },
  bigfile = {
    enabled = true,
    setup = function(ctx)
      vim.api.nvim_create_autocmd({ "LspAttach" }, {
        buffer = ctx.buf,
        callback = function(args)
          vim.schedule(function()
            vim.lsp.buf_detach_client(ctx.buf, args.data.client_id)
          end)
        end,
      })
    end,
  },

  -- from lsp.lua: reference jumping
  words = { enabled = true },

  -- from ui.lua: input, indent guides, statuscolumn
  input = {
    enabled = true,
    win = { backdrop = { bg = "#FFFFFF", blend = 80 } },
  },
  styles = {
    input = { position = "float", relative = "cursor", row = -3, col = 0 },
  },
  indent = { enabled = true, animate = { enabled = false }, char = "▏" },
  scope = { enabled = true },
  statuscolumn = { enabled = true },

  -- from fuzzy_find.lua + development.lua
  picker = {
    enabled = true,
    matcher = { frecency = true },
    win = {
      input = {
        keys = { ["<c-space>"] = { "toggle_live", mode = { "i", "n" } } },
      },
    },
    sources = {
      gh_issue = {},
      gh_pr = {},
    },
  },
  win = {
    backdrop = { bg = "#FFFFFF", blend = 80 },
  },
})

-------------------------- Dim inactive window splits --------------------------
require("vimade").setup({
  recipe = { "default", { animate = true } },
  fadelevel = 0.4,
})

----------------------------- Highlight colors ---------------------------------
require("colorizer").setup({})
map("n", "<leader>co", ":ColorizerToggle<CR>", { desc = "nvim-colorizer: Toggle colorizer" })

-------------------------- git markers in gutter -------------------------------
require("gitsigns").setup({
  on_attach = function(bufnr)
    if vim.api.nvim_buf_get_name(bufnr):match("%.ipynb$") then
      -- Do not attach for .ipynb file, since these are converted
      -- with jupytext.nvim
      return false
    end

    local gs = package.loaded.gitsigns
    local map = utils.buffer(bufnr)

    -- Navigation
    map("n", "]h", function()
      if vim.wo.diff then return "]h" end
      vim.schedule(function() gs.next_hunk() end)
      return "<Ignore>"
    end, { expr = true, desc = "gitsigns: Next change" })

    map("n", "[h", function()
      if vim.wo.diff then return "[h" end
      vim.schedule(function() gs.prev_hunk() end)
      return "<Ignore>"
    end, { expr = true, desc = "gitsigns: Previous change" })

    -- Actions
    map({ "n", "v" }, "<leader>hs", ":Gitsigns stage_hunk<CR>", { desc = "gitsigns: Stage hunk" })
    map({ "n", "v" }, "<leader>hr", ":Gitsigns reset_hunk<CR>", { desc = "gitsigns: Reset hunk" })
    map("n", "<leader>hu", gs.undo_stage_hunk, { desc = "gitsigns: Undo stage hunk" })
    map("n", "<leader>hp", gs.preview_hunk, { desc = "gitsigns: Preview hunk" })
    map("n", "<leader>tb", gs.toggle_current_line_blame, { desc = "gitsigns: Toggle current line blame" })
    map("n", "<leader>hd", gs.diffthis, { desc = "gitsigns: diff this hunk" })
    map("n", "<leader>hD", function() gs.diffthis("~") end, { desc = "gitsigns: diff this hunk? IDK" })

    -- Text object
    map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>")
    map({ "o", "x" }, "ah", ":<C-U>Gitsigns select_hunk<CR>")
  end,
})

-------------------------------- key hints -------------------------------------
require("which-key").setup({ preset = "helix" })
map("n", "<leader>?", function()
  require("which-key").show({ global = false })
end, { desc = "Buffer Local Keymaps (which-key)" })

------------------------------ buffer tab bar ----------------------------------
-- GUI-only (see the manifest in lua/plugins/init.lua).
if m.neovide() then
  require("barbar").setup({
    icons = { filetype = { enabled = false } },
  })
  utils.maps({ "n", "i", "v", "t" }, {
    { "<A-p>", "<Cmd>BufferPrevious<CR>" },
    { "<A-n>", "<Cmd>BufferNext<CR>" },
    { "<A-P>", "<Cmd>BufferMovePrevious<CR>" },
    { "<A-N>", "<Cmd>BufferMoveNext<CR>" },
    { "<A-d>", "<Cmd>BufferWipe<CR>" },
  })
end

-- dropbar.nvim needs no configuration; loaded only under Neovide (see manifest).

------------------------------- scrollbar --------------------------------------
if m.neovide() then
  local minimap = require("mini.map")
  minimap.setup({
    symbols = { encode = minimap.gen_encode_symbols.dot("3x2") },
  })
  minimap.open()
end

-------------------------------- statusbar -------------------------------------
if m.neovide() then
  require("mini.statusline").setup()
end

---------------------------- markdown live preview -----------------------------
map("n", "<leader>md", function()
  -- [Scratch] buffers have no file, so live-preview has nothing to
  -- serve; mirror them to a temp file and stream the buffer into it.
  if m.scratch_buffer(0) then
    m.preview_scratch(0)
  else
    vim.cmd("LivePreview start")
  end
end, { desc = "live-preview: Preview markdown" })
