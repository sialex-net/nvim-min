vim.pack.add({
  "https://github.com/NeogitOrg/neogit",
  "https://github.com/esmuellert/codediff.nvim",
  "https://github.com/folke/snacks.nvim",
})

local neogit = require("neogit")

neogit.setup({
  status = {
    recent_commit_count = 1000,
  },
})

vim.keymap.set("n", "<leader>gn", neogit.open, { desc = "Open Neogit UI" })
