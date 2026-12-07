-- <C-n>/<C-p> in insert mode wrap the closing pair over the next/previous
-- node, as in ~/dotfiles/legacy/nvim (clasp.lua). With the completion menu
-- open, blink.cmp takes the keys first.
return {
  "xzbdmw/clasp.nvim",
  event = { "InsertEnter", "CmdlineEnter" },
  opts = {
    pairs = { ["{"] = "}", ['"'] = '"', ["'"] = "'", ["("] = ")", ["["] = "]", ["$"] = "$" },
  },
  keys = {
    { "<C-n>", function() require("clasp").wrap("next") end, mode = "i", desc = "Wrap pair over next node" },
    { "<C-p>", function() require("clasp").wrap("prev") end, mode = "i", desc = "Wrap pair over previous node" },
  },
}
