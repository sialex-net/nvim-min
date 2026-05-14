local opt = vim.opt

-- lines
opt.cursorline = true -- highlight current line
opt.number = true -- line numbers
opt.relativenumber = true -- relative line numbers
opt.wrap = false -- don't wrap lines
opt.virtualedit = "block"

-- search
opt.ignorecase = true -- case insensitive
opt.smartcase = true -- case sensitive if includes uppercase
opt.hlsearch = true -- highlight search results
opt.incsearch = true -- show matches on typing

-- indentation
opt.autoindent = true -- copy indent from current line
opt.expandtab = true -- <Tab> inserts spaces
opt.list = true -- better cursor when indents are tabs
opt.shiftwidth = 2 -- indent width
opt.softtabstop = 2 -- soft tab stop
opt.smartindent = true
opt.tabstop = 2 -- tab width

-- files
opt.backup = false -- don't create backup files
opt.writebackup = true -- create backup before write
opt.swapfile = true -- create swap files
opt.undofile = true -- persistent undo
opt.undolevels = 10000
opt.undodir = vim.fn.expand("~/.vim/undodir") -- undo directory

-- folds
opt.smoothscroll = false
vim.wo.foldmethod = "manual"
opt.foldlevel = 99 -- all open

opt.clipboard = vim.env.SSH_TTY and "" or "unnamedplus" -- sync with system clipboard

opt.termguicolors = true -- enable 24-bit colors

opt.confirm = true -- confirm save changes before exit
