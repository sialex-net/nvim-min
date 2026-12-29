vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

require("conform").setup({
  formatters_by_ft = {
    ["markdown.mdx"] = { "oxfmt" },
    css = { "oxfmt" },
    javascript = { "oxfmt", "biome-check" },
    javascriptreact = { "oxfmt", "biome-check" },
    json = { "oxfmt", "biome-check" },
    jsonc = { "oxfmt", "biome-check" },
    lua = { "stylua" },
    -- Return nothing when oxfmt is missing, to avoid conform's "Formatters
    -- unavailable" notice on save. Other filetypes still show it.
    markdown = function(bufnr)
      local oxfmt = require("conform").get_formatter_info("oxfmt", bufnr)
      return oxfmt.available and { "oxfmt" } or {}
    end,
    toml = { "taplo" },
    typescript = { "oxfmt", "biome-check" },
    typescriptreact = { "oxfmt", "biome-check" },
    yaml = { "oxfmt" },
  },

  formatters = {
    oxfmt = {
      args = function(_self, ctx)
        local search_dir = ctx.dirname or vim.fn.getcwd()

        -- only search at git root level, not walking up infinitely
        local git_root =
          vim.fn.systemlist("git -C " .. vim.fn.shellescape(search_dir) .. " rev-parse --show-toplevel")[1]

        local project_config = nil
        if git_root and vim.fn.isdirectory(git_root) == 1 then
          for _, name in ipairs({ ".oxfmtrc.jsonc", ".oxfmtrc.json" }) do
            local candidate = git_root .. "/" .. name
            if vim.fn.filereadable(candidate) == 1 then
              project_config = candidate
              break
            end
          end
        end

        -- fallback to global ~/.oxfmtrc.jsonc or ~/.oxfmtrc.json
        if not project_config then
          for _, candidate in ipairs({
            vim.fn.expand("~/.oxfmtrc.jsonc"),
            vim.fn.expand("~/.oxfmtrc.json"),
          }) do
            if vim.fn.filereadable(candidate) == 1 then
              project_config = candidate
              break
            end
          end
        end

        local args = { "--stdin-filepath", ctx.filename }
        if project_config then
          vim.list_extend(args, { "--config", project_config })
        end
        return args
      end,
    },
  },
  default_format_opts = { lsp_format = "fallback" },
  format_on_save = function(bufnr)
    local ignore_filetypes = { "sql" }
    if vim.tbl_contains(ignore_filetypes, vim.bo[bufnr].filetype) then
      return
    end
    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
      return
    end
    if vim.api.nvim_buf_get_name(bufnr):match("/node_modules/") then
      return
    end
    return { timeout_ms = 500, lsp_format = "fallback" }
  end,
})

vim.api.nvim_create_user_command("FormatDisable", function(opts)
  if opts.bang then
    vim.b.disable_autoformat = true
  else
    vim.g.disable_autoformat = true
  end
  vim.notify("Autoformat disabled" .. (opts.bang and " (buffer)" or " (global)"), vim.log.levels.WARN)
end, { desc = "Disable autoformat-on-save", bang = true })

vim.api.nvim_create_user_command("FormatEnable", function()
  vim.b.disable_autoformat = false
  vim.g.disable_autoformat = false
  vim.notify("Autoformat enabled", vim.log.levels.INFO)
end, { desc = "Re-enable autoformat-on-save" })

local auto_format = true

vim.keymap.set("n", "<leader>uf", function()
  auto_format = not auto_format
  if auto_format then
    vim.cmd("FormatEnable")
  else
    vim.cmd("FormatDisable")
  end
end, { desc = "Toggle Autoformat" })

vim.keymap.set({ "n", "v" }, "<leader>cn", "<cmd>ConformInfo<cr>", { desc = "Conform Info" })

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
  require("conform").format({ async = true }, function(err, did_edit)
    if not err and did_edit then
      vim.notify("Code formatted", vim.log.levels.INFO, { title = "Conform" })
    end
  end)
end, { desc = "Format buffer" })

vim.keymap.set({ "n", "v" }, "<leader>cF", function()
  require("conform").format({ formatters = { "injected" }, timeout_ms = 3000 })
end, { desc = "Format Injected Langs" })
