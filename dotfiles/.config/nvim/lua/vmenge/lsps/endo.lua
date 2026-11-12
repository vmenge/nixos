return {
  setup = function(opts)
    vim.lsp.config("endo", {
      cmd = { "endo", "--lsp" },
      filetypes = { "endo" },
      root_markers = { ".git" },
      workspace_required = false,
      capabilities = opts.capabilities,
    })

    vim.lsp.enable("endo")
  end,
}
