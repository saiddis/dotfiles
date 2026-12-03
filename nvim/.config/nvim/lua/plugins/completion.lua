-- Nothing is selected when the completion menu opens: pick an item
-- yourself (<C-n>/<C-p> or <Tab>), which inserts it as you move, as in
-- ~/dotfiles/legacy/nvim. <CR> on an untouched menu is just a new line.
return {
  "saghen/blink.cmp",
  optional = true,
  opts = {
    completion = {
      list = {
        selection = { preselect = false, auto_insert = true },
      },
    },
  },
}
