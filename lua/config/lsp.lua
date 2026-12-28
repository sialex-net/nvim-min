local lsp_keymaps = {
  { keys = "<leader>ca", func = vim.lsp.buf.code_action, desc = "Code Action", has = "codeActionProvider" },
  {
    keys = "<leader>cl",
    func = function()
      if vim.fn.exists(":LspOxlintFixAll") > 0 then
        vim.cmd("LspOxlintFixAll")
      else
        vim.lsp.buf.code_action({
          apply = true,
          context = { only = { "source.fixAll" }, diagnostics = {} },
        })
      end
    end,
    desc = "LSP Fix All",
    has = "codeActionProvider",
  },
  { keys = "<leader>cr", func = vim.lsp.buf.rename,     desc = "Rename",      has = "renameProvider" },
  { keys = "<leader>k",  func = vim.lsp.buf.hover,      desc = "Hover",       has = "hoverProvider" },
}

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then
      return
    end
    for _, km in ipairs(lsp_keymaps) do
      if not km.has or client.server_capabilities[km.has] then
        vim.keymap.set("n", km.keys, km.func, { buffer = args.buf, desc = "LSP: " .. km.desc })
      end
    end
  end,
})

vim.lsp.enable({
  "bashls",
  "biome",
  "cssls",
  "html",
  "jsonls",
  "lua_ls",
  "oxlint",
  "tailwindcss",
  "vtsls",
  "yamlls",
})
