-- installation:
-- pnpm add -g vscode-langservers-extracted

return {
  cmd = { "vscode-css-language-server", "--stdio" },
  filetypes = { "css", "scss", "less" },
  init_options = { provideFormatter = true }, -- enable formatting
  root_markers = { "package.json", ".git" },
  settings = {
    css = { validate = true, lint = { unknownAtRules = "ignore" } },
    less = { validate = true },
    scss = { validate = true },
  },
}
