--============================= Fuzzy finding ==================================
-- snacks.nvim itself (picker config, `matcher`, `win.backdrop`) is configured in
-- ui.lua; this is only the keymap layer.
vim.cmd.highlight({ "link", "SnacksPicker", "Normal" })

local map = require("utils").map

map("n", "<leader><leader>", function() Snacks.picker() end, { desc = "Show pickers" })
map("n", "<leader>:",        function() Snacks.picker.commands() end, { desc = "Command History" })

---- find
map("n", "<leader>fs",       function() Snacks.picker.smart() end, { desc = "Find Files" })
map("n", "<leader>ff",       function() Snacks.picker.files() end, { desc = "Find Files" })
map("n", "<leader>fF",       function() Snacks.picker.files({ hidden = true, ignored = true }) end, { desc = "Find Files" })
map("n", "<leader>bl",       function() Snacks.picker.buffers() end, { desc = "Buffers" })
map("n", "<leader>fr",       function() Snacks.picker.recent() end, { desc = "Recent" })
map("n", "<leader>z",        function() Snacks.picker.zoxide() end, { desc = "Zoxide" })

---- git
map("n", "<leader>gf",       function() Snacks.picker.git_files() end, { desc = "Find Git Files" })
map("n", "<leader>gl",       function() Snacks.picker.git_log() end, { desc = "Git Log" })

---- grep
map("n", "<leader>%",        function() Snacks.picker.lines() end, { desc = "Buffer Lines" })
map("n", "<leader>/",        function() Snacks.picker.grep() end, { desc = "Grep" })
map({ "n", "x" }, "<leader>*", function() Snacks.picker.grep_word() end, { desc = "Visual selection or word" })

---- search
map("n", "<leader>fh",       function() Snacks.picker.help() end, { desc = "Help Pages" })
map("n", "<leader>fb",       function() Snacks.picker.explorer() end, { desc = "File Explorer" })
map("n", "<leader>gj",       function() Snacks.picker.jumps() end, { desc = "Jumps" })
map("n", "<leader>fm",       function() Snacks.picker.keymaps() end, { desc = "Keymaps" })
map("n", "<leader>u",        function() Snacks.picker.undo() end, { desc = "Undo" })

---- LSP
map("n", "grr",              function() Snacks.picker.lsp_references() end, { nowait = true, desc = "References" })
map("n", "gI",               function() Snacks.picker.lsp_implementations() end, { desc = "Goto Implementation" })
map("n", "gy",               function() Snacks.picker.lsp_type_definitions() end, { desc = "Goto T[y]pe Definition" })
