-- Options are automatically loaded before lazy.nvim startup.
require("config.remote_clipboard").setup()

if vim.g.neovide then
  require("config.neovide").setup()
end

-- Lime cursor, the cursor-color of the old ghostty config
-- (~/dotfiles/legacy/ghostty). The terminal draws it in that colour (nvim
-- asks it to, and puts the terminal's own colour back on exit); Neovide uses
-- the text colour too. Set again after every theme change, which clears it.
local function lime_cursor()
  local bg = vim.api.nvim_get_hl(0, { name = "Normal", link = false }).bg
  vim.api.nvim_set_hl(0, "Cursor", { fg = bg or 0x000000, bg = "#25FF5F" })
  vim.api.nvim_set_hl(0, "lCursor", { link = "Cursor" })
end
lime_cursor()
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("lime_cursor", { clear = true }),
  callback = lime_cursor,
})
vim.opt.guicursor:append("a:Cursor/lCursor")

vim.opt.relativenumber = true
vim.g.autoformat = true

-- Python: ty (type checker) + ruff, as in ~/dotfiles/legacy/nvim
vim.g.lazyvim_python_lsp = "ty"

-- Tabs drawn as blank space: the indent guides already mark them, and the
-- default "> " showed through in a split that hadn't been redrawn after a
-- resize. Trailing spaces and nbsp stay visible.
vim.opt.listchars = { tab = "  ", trail = "-", nbsp = "+" }
