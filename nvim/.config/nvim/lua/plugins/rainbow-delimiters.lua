-- Brackets coloured by depth, red outermost. From the old config
-- (~/dotfiles/legacy/nvim, rainbow-delimiters.lua), but at the plugin's own
-- priority: at the old 100, Treesitter's white hid the colours.
return {
  "HiPhish/rainbow-delimiters.nvim",
  enabled = false,
  main = "rainbow-delimiters.setup",
  opts = {
    -- Brackets only, not JSX tags
    query = { javascript = "rainbow-parens", tsx = "rainbow-parens" },
    -- These queries only have tags: below Treesitter (100), so tags keep the
    -- theme's colours. Brackets in their scripts and styles still count.
    priority = { html = 90, svelte = 90, xml = 90 },
  },
}
