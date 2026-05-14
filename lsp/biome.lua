-- installation:
-- pnpm add -D -E @biomejs/biome

local BIOME_CONFIG = { "biome.json", "biome.jsonc" }

return {
  cmd = function(dispatchers, config)
    local cmd = "biome"
    local local_cmd = (config or {}).root_dir and config.root_dir .. "/node_modules/.bin/biome"
    if local_cmd and vim.fn.executable(local_cmd) == 1 then
      cmd = local_cmd
    end
    return vim.lsp.rpc.start({ cmd, "lsp-proxy" }, dispatchers)
  end,
  filetypes = {
    "javascript",
    "javascriptreact",
    "json",
    "jsonc",
    "typescript",
    "typescriptreact",
  },
  workspace_required = true,
  root_dir = function(_, on_dir)
    local cwd = vim.fn.getcwd()
    local root_dir = vim.fs.dirname(vim.fs.find(BIOME_CONFIG, { path = cwd, upward = true })[1])
    on_dir(root_dir)
  end,
}
