--================================ keymap helpers ==============================
-- Shared `vim.keymap.set` stubs, so no file has to alias it by hand.
local M = {}

--- `vim.keymap.set`, deliberately a pass-through: Neovim's own defaults apply
--- (`noremap`, and *not* `silent`). This is therefore the single place to change
--- those defaults for the whole config, should you ever want to.
---@param mode string|string[]
---@param lhs string
---@param rhs string|fun(): string
---@param opts? table
---@return integer id
function M.map(mode, lhs, rhs, opts)
  return vim.keymap.set(mode, lhs, rhs, opts)
end

--- Several keymaps at once in the same mode, from `{ lhs, rhs, desc }` entries.
--- The third field may also be a full opts table.
---@param mode string|string[]
---@param list table[]
function M.maps(mode, list)
  for _, key in ipairs(list) do
    M.map(mode, key[1], key[2], type(key[3]) == "table" and key[3] or { desc = key[3] })
  end
end

--- Buffer-local variant: `local map = require("utils").buffer(bufnr)`, then
--- `map(mode, lhs, rhs, opts)` always targets that buffer.
---@param bufnr integer
---@return fun(mode: string|string[], lhs: string, rhs: any, opts?: table): integer
function M.buffer(bufnr)
  return function(mode, lhs, rhs, opts)
    return M.map(mode, lhs, rhs, vim.tbl_extend("force", opts or {}, { buffer = bufnr }))
  end
end

return M
