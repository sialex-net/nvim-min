vim.pack.add({
  "https://github.com/folke/which-key.nvim",
})

local wk = require("which-key")
wk.setup({
  preset = "helix",
  sort = { "group", "alphanum" },
})
wk.add({
  {
    "<leader>b",
    group = "Buffer",
    expand = function()
      return require("which-key.extras").expand.buf()
    end,
  },
  { "<leader>c", group = "Code" },
  { "<leader>d", group = "Debug" },
  { "<leader>dp", group = "Profiler" },
  { "<leader>f", group = "Find/File" },
  {
    "<leader>fC",
    group = "Copy Path",
    {
      "<leader>fCf",
      function()
        vim.fn.setreg("+", vim.fn.expand("%:p")) -- Copy full file path to clipboard
        vim.notify("Copied full file path: " .. vim.fn.expand("%:p"))
      end,
      desc = "Copy full file path",
    },
    {
      "<leader>fCn",
      function()
        vim.fn.setreg("+", vim.fn.expand("%:t")) -- Copy file name to clipboard
        vim.notify("Copied file name: " .. vim.fn.expand("%:t"))
      end,
      desc = "Copy file name",
    },
    {
      "<leader>fCr",
      function()
        local cwd = vim.fn.getcwd() -- Current working directory
        local full_path = vim.fn.expand("%:p") -- Full file path
        local rel_path = full_path:sub(#cwd + 2) -- Remove cwd prefix and leading slash
        vim.fn.setreg("+", rel_path) -- Copy relative file path to clipboard
        vim.notify("Copied relative file path: " .. rel_path)
      end,
      desc = "Copy relative file path",
    },
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Keymaps (which-key)",
    },
    {
      "<C-w><space>",
      function()
        require("which-key").show({ keys = "<c-w>", loop = true })
      end,
      desc = "Window Hydra Mode (which-key)",
    },
  },
  { "<leader>g", group = "Git" },
  { "<leader>gh", group = "Hunks" },
  { "<leader>p", group = "Put" },
  { "<leader>q", group = "Quit/Session" },
  { "<leader>s", group = "Search" },
  { "<leader>u", group = "UI/Toggle" },
  {
    "<leader>w",
    group = "Windows",
    proxy = "<C-w>",
    expand = function()
      return require("which-key.extras").expand.win()
    end,
  },
  { "<leader>x", group = "Diagnostics/Quickfix", icon = { icon = "󱖫 ", color = "green" } },
  { "g", group = "Go To" },
  { "z", group = "Fold" },
})
