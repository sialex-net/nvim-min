-- https://github.com/jdx/mise

-- installation:
-- mise use -g -y aqua:LuaLS/lua-language-server@latest

---@type vim.lsp.Config
return {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  root_markers = { ".luarc.json", ".luarc.jsonc", "init.lua" },
  settings = {
    Lua = {
      completion = { callSnippet = "Replace" },
      format = { enable = false }, -- prevent stylua conflict
      hint = {
        enable = true,
        arrayIndex = "Disable",
      },
      runtime = {
        version = "LuaJIT",
      },
      workspace = {
        checkThirdParty = false,
        library = {
          vim.env.VIMRUNTIME,
          "${3rd}/luv/library",
        },
      },
    },
  },
}
