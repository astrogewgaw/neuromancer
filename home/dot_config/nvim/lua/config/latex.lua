-- REPL-style LaTeX/emoji to Unicode: \alpha<Tab> -> α, \:smile:<Tab> -> 😄.
-- The symbol table is julia-vim's (downloaded by lua/plugins/julia.lua but not
-- loaded as a plugin); only its autoload table file is sourced, once.
local M = {}

M.filetypes = { julia = true, markdown = true, quarto = true }

local symbols

function M.symbols()
  if symbols == nil then
    symbols = {}
    local plugin = require("lazy.core.config").plugins["julia-vim"]
    local file = plugin and (plugin.dir .. "/autoload/julia_latex_symbols.vim")
    if file and vim.uv.fs_stat(file) then
      vim.cmd.source(vim.fn.fnameescape(file))
      symbols = vim.fn["julia_latex_symbols#get_dict"]()
    end
  end
  return symbols
end

-- The "\name" right before the cursor and its symbol, if it is a known one.
function M.match()
  if not M.filetypes[vim.bo.filetype] then
    return nil
  end
  local _, col = unpack(vim.api.nvim_win_get_cursor(0))
  local before = vim.api.nvim_get_current_line():sub(1, col)
  local name = before:match("(\\[^%s\\]+)$")
  local symbol = name and M.symbols()[name]
  if symbol then
    return name, symbol
  end
end

-- Replace that "\name" by its symbol. Returns true if there was one. The edit
-- is scheduled: blink runs keymap functions where the buffer can't be changed.
function M.expand()
  local name, symbol = M.match()
  if not name then
    return false
  end
  local buf, win = vim.api.nvim_get_current_buf(), vim.api.nvim_get_current_win()
  local row, col = unpack(vim.api.nvim_win_get_cursor(win))
  vim.schedule(function()
    vim.api.nvim_buf_set_text(buf, row - 1, col - #name, row - 1, col, { symbol })
    vim.api.nvim_win_set_cursor(win, { row, col - #name + #symbol })
  end)
  return true
end

return M
