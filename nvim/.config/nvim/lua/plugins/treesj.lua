-- J splits a block (arguments, table, object) over several lines, or joins
-- it back onto one, as in ~/dotfiles/legacy/nvim (treesj.lua)
return {
  "Wansmer/treesj",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  keys = {
    { "J", "<cmd>TSJToggle<cr>", desc = "Split/join block" },
  },
  opts = {
    use_default_keymaps = false,
    cursor_behavior = "hold",
    notify = false,
  },
}
