-- installation:
-- pnpm add -g vscode-langservers-extracted

return {
  cmd = { "vscode-json-language-server", "--stdio" },
  filetypes = { "json", "jsonc" },
  -- vscode-json-language-server only advertises documentFormattingProvider
  -- when provideFormatter is set at init. Without it, :lua vim.lsp.buf.format
  -- returns "no matching language servers" and conform's lsp_format fallback
  -- has no provider to call.
  init_options = {
    provideFormatter = true,
  },
  settings = {
    json = {
      validate = { enable = true },
      format = { enable = true },
    },
  },
}
