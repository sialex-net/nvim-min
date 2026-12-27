vim.pack.add({
  {
    src = "https://github.com/saghen/blink.cmp",
    version = vim.version.range("^1"),
  },
})

-- Lazy load on first insert mode entry
local group = vim.api.nvim_create_augroup("BlinkCmpLazyLoad", { clear = true })

vim.api.nvim_create_autocmd("InsertEnter", {
  pattern = "*",
  group = group,
  once = true,
  callback = function()
    local function do_setup()
      require("blink.cmp").setup({
        keymap = { preset = "super-tab" },
        appearance = {
          nerd_font_variant = "mono",
          use_nvim_cmp_as_default = true,
        },
        completion = {
          documentation = { auto_show = false },
        },
        sources = {
          default = { "lsp", "path", "snippets", "buffer" },
        },
        fuzzy = { implementation = "prefer_rust" },
      })
    end

    -- vim.pack has no build hook, so blink's native fuzzy lib won't appear
    -- by itself. Trigger its download here: first run in a fresh sandbox
    -- fetches the binary, subsequent runs are a no-op. If it fails, setup
    -- still runs and prefer_rust falls back to Lua silently.
    local ok, download = pcall(require, "blink.cmp.fuzzy.download")
    if ok then
      download.ensure_downloaded(function(err)
        if err then
          vim.notify(
            "blink.cmp: native-lib download failed, using Lua matcher: " .. tostring(err),
            vim.log.levels.WARN
          )
        end
        do_setup()
      end)
    else
      do_setup()
    end
  end,
})
