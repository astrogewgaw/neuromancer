-- Colorscheme of the active rice (~/.bin/rice.sh writes ~/.cache/rice/nvim):
-- one line, "<colorscheme> <background>". A rice without its own colorscheme
-- gets kanagawa, with dark/light following the rice's background.
-- rice.sh also calls apply() in every running nvim when the rice changes.
local M = {}

M.default = "kanagawa"

function M.apply()
  local scheme, background = M.default, nil
  local f = io.open(vim.fn.expand("~/.cache/rice/nvim"), "r")
  if f then
    local line = f:read("*l") or ""
    f:close()
    local s, b = line:match("^(%S*)%s*(%S*)")
    if s and s ~= "" and s ~= "-" then
      scheme = s
    end
    if b == "light" or b == "dark" then
      background = b
    end
  end
  if background then
    vim.o.background = background
  end
  local ok = pcall(vim.cmd.colorscheme, scheme)
  if not ok and scheme ~= M.default then
    pcall(vim.cmd.colorscheme, M.default)
  end
  return scheme
end

return M
