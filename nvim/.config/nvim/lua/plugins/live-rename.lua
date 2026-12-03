-- <leader>rn renames the symbol under the cursor in place, every use of it
-- highlighted as you type, as in ~/dotfiles/legacy/nvim (live-rename.lua)
return {
  "saecki/live-rename.nvim",
  keys = {
    {
      "<leader>rn",
      function()
        require("live-rename").rename()
      end,
      desc = "Rename keyword",
    },
  },
  opts = {
    prepare_rename = true,
    request_timeout = 1500,
    keys = {
      submit = { { "n", "<cr>" }, { "v", "<cr>" }, { "i", "<cr>" } },
      cancel = { { "n", "<esc>" }, { "n", "q" } },
    },
    hl = { current = "CurSearch", others = "Search" },
  },
  init = function()
    -- Save the files a rename changed (old config, lsp.lua); applies to
    -- every LSP rename, <leader>cr and grn too
    local apply = vim.lsp.handlers["textDocument/rename"]
    vim.lsp.handlers["textDocument/rename"] = function(err, result, ctx, config)
      apply(err, result, ctx, config)
      if err or not result then
        return
      end
      local uris = {}
      for uri in pairs(result.changes or {}) do
        uris[#uris + 1] = uri
      end
      for _, change in ipairs(result.documentChanges or {}) do
        if change.textDocument then
          uris[#uris + 1] = change.textDocument.uri
        end
      end
      for _, uri in ipairs(uris) do
        local buf = vim.uri_to_bufnr(uri)
        if vim.api.nvim_buf_is_loaded(buf) then
          vim.api.nvim_buf_call(buf, function()
            vim.cmd("silent update")
          end)
        end
      end
    end
  end,
}
