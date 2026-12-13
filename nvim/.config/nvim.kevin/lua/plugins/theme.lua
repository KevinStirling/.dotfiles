-- Follows the Omarchy system theme.
-- Omarchy won't stage Lua from a theme cloned from git, so the theme's own
-- neovim/pack.lua is loaded straight from ~/.config/omarchy/themes/<name>/.
local name_file = vim.fn.expand("~/.local/state/omarchy/current/theme.name")
local name = vim.fn.filereadable(name_file) == 1 and vim.trim(vim.fn.readfile(name_file)[1] or "") or ""

for _, dir in ipairs({ "~/.config/omarchy/themes/", "/usr/share/omarchy/themes/" }) do
  local file = vim.fn.expand(dir .. name .. "/neovim/pack.lua")
  if name ~= "" and vim.fn.filereadable(file) == 1 then
    dofile(file)
    return
  end
end

-- No vim.pack theme file for this Omarchy theme: fall back to no-clown-fiesta.
vim.pack.add({ "https://github.com/no-clown-fiesta/no-clown-fiesta.nvim" }, { confirm = false })
require("no-clown-fiesta").setup({ transparent = true })
vim.o.winborder = "rounded"
vim.cmd.colorscheme("no-clown-fiesta")
