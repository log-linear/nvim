--========================= Plugin manifest (vim.pack) =========================
--[[
Plugins are installed and loaded by the built-in `vim.pack` (Neovim >= 0.13).
There is no plugin manager and no deferred loading: everything listed here is put
on the 'runtimepath' during startup and configured by the modules below.

  :packupdate              fetch and review updates, then `:write` to confirm
  :packdel {name}          remove a plugin deleted from the list below
  :checkhealth vim.pack

`nvim-pack-lock.json` next to this file ('packlockfile') records the exact
revision of every plugin. Keep it under version control: on a fresh machine
`vim.pack` installs precisely those revisions, so the config is reproducible.
--]]

local gh = "https://github.com/"
local semver = vim.version.range

--========================== globals for the plugins ===========================
-- Must be set before the plugins' own scripts are sourced, i.e. here rather than
-- in the configuration modules below.

-- nvim-treesitter-textobjects: disable the built-in ftplugin mappings to avoid
-- conflicts (see runtime/ftplugin in the Neovim source).
vim.g.no_plugin_maps = true

-- vim-sendtowindow: define our own mappings, none of the plugin's defaults.
vim.g.sendtowindow_use_defaults = 0

-- vim-sandwich is not installed; kept in case it returns.
vim.g.sandwich_no_default_key_mappings = 1

-- barbar.nvim is GUI-only: don't let its plugin/ file auto-setup before the
-- options in plugins/ui.lua are applied.
vim.g.barbar_auto_setup = false

-- R.nvim: data-pipeline functions offered by its completions.
vim.g.R_fun_data_1 = {
  "select",
  "rename",
  "mutate",
  "filter",
  "group_by",
  "pivot_longer",
  "pivot_wider",
  "unnest_longer",
  "unnest_wider",
  "hoist",
  "separate_wider_delim",
  "complete",
  "drop_na",
  "fill",
}
vim.g.R_fun_data_2 = {
  mutate = { "*" },
  rename = { "*" },
  filter = { "*" },
  group_by = { "*" },
  ggplot = { "aes" },
  with = { "*" },
  summarize = { "*" },
  summarise = { "*" },
  hoist = { "*" },
  separate_wider_delim = { "*" },
  complete = { "*" },
  drop_na = { "*" },
  fill = { "*" },
}

--============================== maintenance hook ==============================
-- Must be registered before the first `vim.pack.add()` to also see the "install"
-- events of a fresh machine. `:packupdate` rewrites plugin code, so refresh the
-- treesitter parsers afterwards. Queued to VimEnter because the plugin's commands
-- do not exist yet while this module runs. (blink.cmp downloads its own prebuilt
-- fuzzy library, so it needs no build step.)
local pending_builds = {}
vim.api.nvim_create_autocmd("PackChanged", {
  pattern = { "install", "update" },
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" then pending_builds[#pending_builds + 1] = "TSUpdate" end
  end,
})
vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    for _, cmd in ipairs(pending_builds) do vim.cmd(cmd) end
    pending_builds = {}
  end,
})

--================================== plugins ===================================
-- Order matters: `plugin/` scripts are sourced in 'runtimepath' order, so each
-- plugin's dependencies come first.

vim.pack.add({
  -- libraries ------------------------------------------------------------------
  { src = gh .. "nvim-lua/plenary.nvim" },
  { src = gh .. "folke/snacks.nvim" },

  -- completion -------------------------------------------------------------------
  { src = gh .. "saghen/blink.compat" }, -- also provides the `cmp` shim used below
  { src = gh .. "rcarriga/cmp-dap" },
  { src = gh .. "R-nvim/cmp-r" },
  { src = gh .. "rafamadriz/friendly-snippets" },
  { src = gh .. "saghen/blink.cmp", version = semver("*") },

  -- treesitter ---------------------------------------------------------------------
  { src = gh .. "nvim-treesitter/nvim-treesitter", version = "main" },
  { src = gh .. "nvim-treesitter/nvim-treesitter-textobjects", version = "main" },
  { src = gh .. "nvim-treesitter/nvim-treesitter-context" },
  { src = gh .. "LiadOz/nvim-dap-repl-highlights" },
  { src = gh .. "windwp/nvim-ts-autotag" },

  -- LSP ------------------------------------------------------------------------------
  { src = gh .. "neovim/nvim-lspconfig" },
  { src = gh .. "b0o/schemastore.nvim" },
  { src = gh .. "jmbuhr/otter.nvim" },

  -- debugging --------------------------------------------------------------------------
  { src = gh .. "mfussenegger/nvim-dap" },
  { src = gh .. "mfussenegger/nvim-dap-python" },

  -- editing ------------------------------------------------------------------------------
  { src = gh .. "kylechui/nvim-surround", version = semver("*") },
  { src = gh .. "junegunn/vim-easy-align" },
  { src = gh .. "windwp/nvim-autopairs" },
  { src = gh .. "stevearc/oil.nvim" },
  { src = gh .. "echasnovski/mini.splitjoin" },

  -- development ----------------------------------------------------------------------------
  { src = gh .. "ThePrimeagen/refactoring.nvim" },
  { src = gh .. "tpope/vim-fugitive" },
  { src = gh .. "stevearc/conform.nvim" },
  { src = gh .. "mfussenegger/nvim-lint" },
  { src = gh .. "karoliskoncevicius/vim-sendtowindow" },

  -- languages ----------------------------------------------------------------------------------
  { src = gh .. "R-nvim/R.nvim" },
  { src = gh .. "goerz/jupytext.nvim", version = "v0.2.0" },
  { src = gh .. "hat0uma/csvview.nvim" },
  { src = gh .. "tpope/vim-dadbod" },
  { src = gh .. "kristijanhusak/vim-dadbod-completion" },

  -- UI ------------------------------------------------------------------------------------------
  { src = gh .. "tadaa/vimade" },
  { src = gh .. "NvChad/nvim-colorizer.lua" },
  { src = gh .. "lewis6991/gitsigns.nvim" },
  { src = gh .. "folke/which-key.nvim" },
  { src = gh .. "brianhuster/live-preview.nvim" },
  { src = gh .. "azorng/goose.nvim" },
  { src = gh .. "MeanderingProgrammer/render-markdown.nvim" },
})

-- GUI-only plugins: excluded from the list so terminal sessions do not pay for
-- cloning, loading and configuring them.
if require("functions").neovide() then
  vim.pack.add({
    { src = gh .. "romgrk/barbar.nvim", version = semver("^1.0.0") },
    { src = gh .. "Bekaboo/dropbar.nvim" },
    { src = gh .. "echasnovski/mini.map" },
    { src = gh .. "echasnovski/mini.statusline" },
  })
end

--======================== per-plugin configuration ============================
-- `require` puts each plugin's Lua modules on the path immediately, so they can
-- be configured here even though their `plugin/` scripts are only sourced at the
-- end of startup.

require("plugins.ui")         -- snacks (single setup), gitsigns, which-key, ...
require("plugins.treesitter")
require("plugins.completion") -- blink.cmp
require("plugins.editing")
require("plugins.development")-- nvim-dap, conform, nvim-lint, refactoring
require("plugins.fuzzy_find") -- snacks picker keymaps
require("plugins.lsp")        -- otter
require("plugins.lang")       -- R.nvim, jupytext, csvview
require("plugins.database")   -- vim-dadbod
require("plugins.ai")         -- goose.nvim
