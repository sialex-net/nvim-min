local map = vim.keymap.set

-- better up/down
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })
map({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })

-- buffers
map("n", "<S-Tab>", "<Cmd>bprevious<CR>", { desc = "Previous Buffer" })
map("n", "<Tab>", "<Cmd>bnext<CR>", { desc = "Next Buffer" })
map("n", "<Leader>`", "<Cmd>e#<CR>", { desc = "Other Buffer" })
map("n", "<Leader>bD", "<Cmd>:bd<CR>", { desc = "Delete Buffer and Window" })

-- comments
map("n", "gcO", "O<Esc>Vcx<Esc><Cmd>normal gcc<CR>fxa<BS>", { desc = "Comment Above" })
map("n", "gco", "o<Esc>Vcx<Esc><Cmd>normal gcc<CR>fxa<BS>", { desc = "Comment Below" })

-- go to
map("n", "gh", "^", { desc = "Start of Line" })
map("n", "gl", "$", { desc = "End of Line" })

-- indent
map("v", "<", "<gv")
map("v", ">", ">gv")

-- lines
map("i", "<A-k>", "<Esc><Cmd>m .-2<CR>==gi", { desc = "Move Up" })
map("n", "<A-k>", "<Cmd>execute 'move .-' . (v:count1 + 1)<CR>==", { desc = "Move Up" })
map("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<CR>gv=gv", { desc = "Move Up" })
map("i", "<A-j>", "<Esc><Cmd>m .+1<CR>==gi", { desc = "Move Down" })
map("n", "<A-j>", "<Cmd>execute 'move .+' . v:count1<CR>==", { desc = "Move Down" })
map("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<CR>gv=gv", { desc = "Move Down" })

-- quit
map("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit Neovim" })

-- save
map({ "i", "x", "n", "s" }, "<C-s>", "<Cmd>w<CR><Esc>", { desc = "Save File" })

-- search -- https://github.com/mhinz/vim-galore#saner-behavior-of-n-and-n
map("n", "n", "'Nn'[v:searchforward].'zv'", { expr = true, desc = "Next Search Result" })
map("x", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
map("o", "n", "'Nn'[v:searchforward]", { expr = true, desc = "Next Search Result" })
map("n", "N", "'nN'[v:searchforward].'zv'", { expr = true, desc = "Prev Search Result" })
map("x", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })
map("o", "N", "'nN'[v:searchforward]", { expr = true, desc = "Prev Search Result" })
map({ "i", "n" }, "<Esc>", "<Cmd>noh<CR><Esc>", { desc = "Clear Search" })

-- select
map("n", "==", "gg<S-v>G", { desc = "Select All" })

-- tabs
map("n", "<Leader><Tab>l", "<Cmd>tablast<CR>", { desc = "Last Tab" })
map("n", "<Leader><Tab>o", "<Cmd>tabonly<CR>", { desc = "Close Other Tabs" })
map("n", "<Leader><Tab>f", "<Cmd>tabfirst<CR>", { desc = "First Tab" })
map("n", "<Leader><Tab><Tab>", "<Cmd>tabnew<CR>", { desc = "New Tab" })
map("n", "<Leader><Tab>]", "<Cmd>tabnext<CR>", { desc = "Next Tab" })
map("n", "<Leader><Tab>d", "<Cmd>tabclose<CR>", { desc = "Close Tab" })
map("n", "<Leader><Tab>[", "<Cmd>tabprevious<CR>", { desc = "Previous Tab" })

-- windows
map("n", "<C-S-Up>", "<Cmd>resize +5<CR>", { desc = "Increase Window Height" })
map("n", "<C-S-Down>", "<Cmd>resize -5<CR>", { desc = "Decrease Window Height" })
map("n", "<C-S-Right>", "<Cmd>vertical resize +5<CR>", { desc = "Increase Window Width" })
map("n", "<C-S-Left>", "<Cmd>vertical resize -5<CR>", { desc = "Decrease Window Width" })
map("n", "<Leader>ww", "<C-W>p", { desc = "Other Window", remap = true })
map("n", "<Leader>wd", "<C-W>c", { desc = "Delete Window", remap = true })
map("n", "<Leader>w-", "<C-W>s", { desc = "Split Window Below", remap = true })
map("n", "<Leader>w|", "<C-W>v", { desc = "Split Window Right", remap = true })
