return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      -- Only goimports, as in the old config; LazyVim also runs gofumpt
      go = { "goimports" },
    },
  },
}
