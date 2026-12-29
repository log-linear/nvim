--================================= init.lua ===================================
require("options")
require("keymaps")
require("autocommands")
require("colorscheme")
require("filetype")
require("plugins")
require("lsp")  -- Load after `plugins` so we get `nvim-lspconfig`

----------------------------- environment settings -----------------------------
if vim.loop.os_uname().sysname == "Windows_NT" then
  local winvimpath = vim.fn.stdpath("config") .. "/win.vim"
  vim.fn.execute("source " .. winvimpath)
end

local workvimpath = vim.fn.stdpath("config") .. "/work.lua"
if vim.loop.fs_stat(workvimpath) then
  vim.fn.execute("source " .. vim.fn.stdpath("config") .. "/work.lua")
end
