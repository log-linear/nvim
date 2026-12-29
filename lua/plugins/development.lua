--============================== Development ===================================
local utils = require("utils")
local map = utils.map

-- (re-)reads launch.json if present
local reload_launchjs = function()
  if vim.fn.filereadable(".vscode/launch.json") then
    require("dap.ext.vscode").load_launchjs(nil, { cpptools = { "c", "cpp" } })
  end
end

----------------------------------- REPL --------------------------------------
-- vim-sendtowindow's defaults are disabled via `g:sendtowindow_use_defaults`.
map({ "n", "i" }, "<A-CR>", "<Esc><Plug>SendDown", { desc = "send: to next window" })
map("x", "<A-CR>", "<Plug>SendDownV", { desc = "send: selection to next window" })

-------------------------------- Debugging ------------------------------------
require("dap-python").setup()
require("dap").defaults.fallback.terminal_win_cmd = "vs new | set nobl"

vim.fn.sign_define("DapBreakpoint", { text = "⦿", texthl = "", linehl = "", numhl = "" })

local dap_keys = {
  {
    "<leader>dc",
    function()
      reload_launchjs()
      require("dap").continue()
    end,
    "DAP: Continue/start debugging session",
  },
  { "<Leader>dT",  ":lua require'dap'.terminate()<CR>",                "DAP: Terminate debugging session" },
  { "<leader>d,",  ":lua require'dap'.pause()<CR>",                    "DAP: Pause debugging session" },
  { "<leader>dso", ":lua require'dap'.step_over()<CR>",                "DAP: Step Over" },
  { "<leader>dsi", ":lua require'dap'.step_into()<CR>",                "DAP: Step Into" },
  { "<leader>dsx", ":lua require'dap'.step_out()<CR>",                 "DAP: Step Out" },
  { "<leader>dsb", ":lua require'dap'.step_back()<CR>",                "DAP: Step Back" },
  { "<leader>dj",  ":lua require'dap'.down()<CR>",                     "DAP: Go down current stacktrace" },
  { "<leader>dk",  ":lua require'dap'.up()<CR>",                       "DAP: Go up current stacktrace" },
  { "<Leader>d.",  ":lua require'dap'.toggle_breakpoint()<CR>",        "DAP: Toggle breakpoint" },
  { "<Leader>dr",  ":lua require'dap'.repl.toggle({height = 25})<CR>", "DAP: Toggle REPL" },
  {
    "<Leader>dl",
    function()
      reload_launchjs()
      require("dap").run_last()
    end,
    "DAP: Run last debugging session configuration",
  },
  { "<leader>dtm", ":lua require('dap-python').test_method()<CR>",         "DAP: Test method" },
  { "<leader>dtc", ":lua require('dap-python').test_class()<CR>",          "DAP: Test class" },
  { "<leader>ds",  ":lua require('dap-python').debug_selection()<CR>",     "DAP: Debug selection" },
}

utils.maps("n", dap_keys)

-- Right click menu items
vim.cmd.amenu([[PopUp.DAP:\ Continue/start\ debugging\ session :lua require'dap'.continue()<CR>]])
vim.cmd.amenu([[PopUp.DAP:\ Terminate\ debugging\ session :lua require'dap'.terminate()<CR>]])
vim.cmd.amenu([[PopUp.DAP:\ Pause\ debugging\ session :lua require'dap'.pause()<CR>]])
vim.cmd.amenu([[PopUp.DAP:\ Step\ Over :lua require'dap'.step_over()<CR>]])
vim.cmd.amenu([[PopUp.DAP:\ Step\ Into :lua require'dap'.step_into()<CR>]])
vim.cmd.amenu([[PopUp.DAP:\ Step\ Out :lua require'dap'.step_out()<CR>]])
vim.cmd.amenu([[PopUp.DAP:\ Step\ Back :lua require'dap'.step_back()<CR>]])
vim.cmd.amenu([[PopUp.DAP:\ Go\ down\ current\ stacktrace :lua require'dap'.down()<CR>]])
vim.cmd.amenu([[PopUp.DAP:\ Go\ up\ current\ stacktrace :lua require'dap'.up()<CR>]])
vim.cmd.amenu([[PopUp.DAP:\ Toggle\ breakpoint :lua require'dap'.toggle_breakpoint()<CR>]])
vim.cmd.amenu([[PopUp.DAP:\ Open\ REPL :lua require'dap'.repl.open({height = 25})<CR>]])
vim.cmd.amenu([[PopUp.DAP:\ Run\ last\ debugging\ session\ configuration :lua require'dap'.run_last()<CR>]])
vim.cmd.amenu([[PopUp.DAP:\ Test\ method :lua require('dap-python').test_method()]])
vim.cmd.amenu([[PopUp.DAP:\ Test\ class :lua require('dap-python').test_class()]])
vim.cmd.amenu([[PopUp.DAP:\ Debug\ selection :lua require('dap-python').debug_selection()<CR>]])

--------------------------- Extended refactoring ------------------------------
require("refactoring").setup()

map("x", "cre",  ":Refactor extract<CR>",               { desc = "Refactor: extract" })
map("x", "crf",  ":Refactor extract_to_file<CR>",       { desc = "Refactor: extract to file" })
map("x", "crv",  ":Refactor extract_var<CR>",           { desc = "Refactor: extract var" })
map({ "n", "x" }, "cri", ":Refactor inline_var<CR>",    { desc = "Refactor: inline var" })
map("n", "crI",  ":Refactor inline_func<CR>",           { desc = "Refactor: inline func" })
map("n", "crb",  ":Refactor extract_block<CR>",         { desc = "Refactor: extract block" })
map("n", "crbf", ":Refactor extract_block_to_file<CR>", { desc = "Refactor: extract block to file" })

--------------------------------- Git support ---------------------------------
-- vim-fugitive needs no configuration.

----------------------------- Code formatting ---------------------------------
require("conform").setup({
  formatters_by_ft = {
    python = { "isort", "black" },
    javascript = { "prettierd", "prettier", stop_after_first = true },
    yaml = { "prettier" },
    sql = { "sqlfluff" },
  },
  default_format_opts = {
    lsp_format = "prefer",
  },
  formatters = {
    sqlfluff = {
      command = "sqlfluff",
      args = { "fix", "--dialect", "ansi", "$FILENAME" },
      stdin = false,
      cwd = function()
        return vim.fn.getcwd()
      end,
    },
  },
})
vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

---------------------------------- Linting ------------------------------------
require("lint").linters_by_ft = {
  sql = { "sqlfluff" },
}
vim.api.nvim_create_autocmd({ "BufReadPost" }, {
  callback = function()
    require("lint").try_lint()
  end,
})

----------- GitHub issue/PR pickers (snacks.nvim configured in ui.lua) --------
map("n", "<leader>ghi", function() Snacks.picker.gh_issue() end, { desc = "GitHub Issues (open)" })
map("n", "<leader>ghI", function() Snacks.picker.gh_issue({ state = "all" }) end, { desc = "GitHub Issues (all)" })
map("n", "<leader>ghp", function() Snacks.picker.gh_pr() end, { desc = "GitHub Pull Requests (open)" })
map("n", "<leader>ghP", function() Snacks.picker.gh_pr({ state = "all" }) end, { desc = "GitHub Pull Requests (all)" })
