vim.pack.add({
  "https://github.com/gbprod/yanky.nvim",
})

local _yanky_loaded = false

local function load_yanky()
  if _yanky_loaded then
    return
  end
  _yanky_loaded = true

  require("yanky").setup({
    highlight = { timer = 150 },
  })
end

local group = vim.api.nvim_create_augroup("YankyLazyLoad", { clear = true })

vim.api.nvim_create_autocmd({ "TextYankPost" }, {
  pattern = "*",
  group = group,
  once = true,
  callback = function()
    load_yanky()
  end,
})

-- stylua: ignore start
vim.keymap.set({ "n", "x" }, "<Leader>y", function() load_yanky() require("snacks").picker.yanky() end, { desc = "Yank History" })
vim.keymap.set({ "n", "x" }, "y", function() load_yanky() return "<Plug>(YankyYank)" end, { expr = true, desc = "Yank" })
vim.keymap.set({ "n", "x" }, "p", function() load_yanky() return "<Plug>(YankyPutAfter)" end, { expr = true, desc = "Put After" })
vim.keymap.set({ "n", "x" }, "P", function() load_yanky() return "<Plug>(YankyPutBefore)" end, { expr = true, desc = "Put Before" })
vim.keymap.set({ "n", "x" }, "gp", function() load_yanky() return "<Plug>(YankyGPutAfter)" end, { expr = true, desc = "Put After (Selection)" })
vim.keymap.set({ "n", "x" }, "gP", function() load_yanky() return "<Plug>(YankyGPutBefore)" end, { expr = true, desc = "Put Before (Selection)" })
vim.keymap.set("n", "<C-n>", function() load_yanky() return "<Plug>(YankyNextEntry)" end, { expr = true, desc = "Next Yank" })
vim.keymap.set("n", "<C-p>", function() load_yanky() return "<Plug>(YankyPreviousEntry)" end, { expr = true, desc = "Prev Yank" })
vim.keymap.set("n", "<Leader>pi", function() load_yanky() return "<Plug>(YankyPutIndentAfterLinewise)" end, { expr = true, desc = "Put Indent After (Line)" })
vim.keymap.set("n", "<Leader>pI", function() load_yanky() return "<Plug>(YankyPutIndentBeforeLinewise)" end, { expr = true, desc = "Put Indent Before (Line)" })
vim.keymap.set("n", "<Leader>pr", function() load_yanky() return "<Plug>(YankyPutIndentAfterShiftRight)" end, { expr = true, desc = "Put & Shift Right" })
vim.keymap.set("n", "<Leader>pl", function() load_yanky() return "<Plug>(YankyPutIndentAfterShiftLeft)" end, { expr = true, desc = "Put & Shift Left" })
vim.keymap.set("n", "<Leader>pf", function() load_yanky() return "<Plug>(YankyPutAfterFilter)" end, { expr = true, desc = "Put After Filter" })
