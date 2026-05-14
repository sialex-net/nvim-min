vim.pack.add({ "https://github.com/folke/tokyonight.nvim" })
require("tokyonight").setup({
  style = "storm", -- "day", "moon", "night"
})

vim.cmd("colorscheme tokyonight")
