-- Revert keys from the old config (~/dotfiles/legacy/nvim, gitsigns.lua)
return {
  "lewis6991/gitsigns.nvim",
  keys = {
    { "<leader>gr", ":Gitsigns reset_hunk<cr>", mode = { "n", "x" }, desc = "Revert hunk" },
    { "<leader>gR", "<cmd>Gitsigns reset_buffer<cr>", desc = "Revert buffer" },
  },
}
