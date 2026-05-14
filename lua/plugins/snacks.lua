vim.pack.add({
  "https://github.com/folke/snacks.nvim",
  "https://github.com/nvim-tree/nvim-web-devicons",
})

local Snacks = require("snacks")

Snacks.setup({
  bigfile = {
    enabled = true,
    size = 1.5 * 1024 * 1024, -- 1.5MB
  },
  explorer = { enabled = true, replace_netrw = true },
  indent = { enabled = true },
  input = { enabled = true },
  layout = { enabled = true },
  notifier = { enabled = true },
  quickfile = { enabled = true },
  scope = { enabled = true },
  scratch = { enabled = true },
  statuscolumn = { enabled = true },
  terminal = { enabled = true },
  toggle = { enabled = true },

  picker = {
    sources = {
      diagnostics = {
        win = {
          list = {
            wo = {
              wrap = true,
            },
          },
        },
      },
      files = {
        hidden = true,
        ignored = false,
        win = {
          input = {
            keys = {
              ["<S-f>"] = "toggle_follow",
              ["<S-h>"] = "toggle_hidden",
              ["<S-i>"] = "toggle_ignored",
            },
          },
        },
        exclude = {
          "**/.DS_Store",
          "**/node_modules/*",
        },
      },
      grep = {
        hidden = true,
        ignored = false,
        win = {
          input = {
            keys = {
              ["<S-f>"] = "toggle_follow",
              ["<S-h>"] = "toggle_hidden",
              ["<S-i>"] = "toggle_ignored",
            },
          },
        },
        exclude = {
          "**/.DS_Store",
          "**/node_modules/*",
        },
      },
      grep_buffers = {},
      explorer = {
        auto_close = true,
        diagnostics = true,
        diagnostics_open = false,
        exclude = { "**/.DS_Store" },
        focus = "list",
        follow_file = true,
        git_status = true,
        git_status_open = false,
        git_untracked = true,
        hidden = true,
        ignored = true,
        jump = { close = true },
        supports_live = true,
        tree = true,
        watch = true,
      },
    },
  },
})

vim.api.nvim_create_autocmd("VimEnter", {
  once = true, -- run exactly once
  callback = function()
    -- run after everything is loaded — safe with vim.pack
    vim.schedule(function()
      -- Snacks.toggle.option("spell", { name = "Spelling" }):map("<Leader>us")
      Snacks.toggle.option("wrap", { name = "Wrap" }):map("<Leader>uw")
      Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<Leader>uL")
      Snacks.toggle.diagnostics():map("<Leader>ud")
      Snacks.toggle.line_number():map("<Leader>ul")
      Snacks.toggle
        .option("conceallevel", {
          off = 0,
          on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2,
          name = "Conceal Level",
        })
        :map("<Leader>uc")
      Snacks.toggle
        .option("showtabline", {
          off = 0,
          on = vim.o.showtabline > 0 and vim.o.showtabline or 2,
          name = "Tabline",
        })
        :map("<Leader>uA")
      Snacks.toggle.treesitter():map("<Leader>uT")
      Snacks.toggle.indent():map("<Leader>ug")
      Snacks.toggle.scroll():map("<Leader>uS")
      Snacks.toggle.profiler():map("<Leader>dpp")
      Snacks.toggle.profiler_highlights():map("<Leader>dph")
      Snacks.toggle.zoom():map("<Leader>wm"):map("<Leader>uZ")
      Snacks.toggle.zen():map("<Leader>uz")
    end)
  end,
})

-- stylua: ignore start
local   keymaps = {
    -- Top Pickers & Explorer
    { "<Leader><Space>", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
    { "<Leader>/", function() Snacks.picker.grep() end, desc = "Grep" },
    { "<Leader>:", function() Snacks.picker.command_history() end, desc = "Command History" },
    { "<Leader>n", function() Snacks.picker.notifications() end, desc = "Notification History" },
    { "<Leader>e", function() Snacks.explorer() end, desc = "File Explorer" },
    {
      "<Leader>,", function()
        Snacks.picker.buffers({
          win = {
            input = {
              keys = {
                -- ["dd"] = "bufdelete",
                ["<C-d>"] = { "bufdelete", mode = { "n", "i" } },
              },
            },
            -- list = { keys = { ["dd"] = "bufdelete" } },
          },
        })
      end, desc = "Buffers",
    },
    -- find
    { "<Leader>fb", function() Snacks.picker.buffers() end, desc = "Buff" },
    { "<Leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find Config File" },
    { "<Leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
    { "<Leader>fg", function() Snacks.picker.git_files() end, desc = "Find Git Files" },
    { "<Leader>fp", function() Snacks.picker.projects() end, desc = "Projects" },
    { "<Leader>fr", function() Snacks.picker.recent() end, desc = "Recent" },
    { "<leader>fR", function() Snacks.picker.recent({ filter = { cwd = true } }) end, { desc = "Recent Local" }},
    -- git
    { "<Leader>gb", function() Snacks.picker.git_branches() end, desc = "Git Branches" },
    { "<Leader>gl", function() Snacks.picker.git_log() end, desc = "Git Log" },
    { "<Leader>gL", function() Snacks.picker.git_log_line() end, desc = "Git Log Line" },
    { "<Leader>gs", function() Snacks.picker.git_status() end, desc = "Git Status" },
    { "<Leader>gS", function() Snacks.picker.git_stash() end, desc = "Git Stash" },
    { "<Leader>gp", function() Snacks.picker.git_diff() end, desc = "Git Diff Picker (Hunks)" },
    { "<Leader>gP", function() Snacks.picker.git_diff({ base = "origin" }) end, desc = "Git Diff Picker (origin)" },
    { "<Leader>gf", function() Snacks.picker.git_log_file() end, desc = "Git Log File" },
    -- Grep
    { "<Leader>sb", function() Snacks.picker.lines() end, desc = "Buffer Lines" },
    { "<Leader>sB", function() Snacks.picker.grep_buffers() end, desc = "Grep Open Buffers" },
    { "<Leader>sg", function() Snacks.picker.grep() end, desc = "Grep" },
    { "<Leader>sw", function() Snacks.picker.grep_word() end, desc = "Visual selection or word", mode = { "n", "x" } },
    -- search
    { '<Leader>s"', function() Snacks.picker.registers() end, desc = "Registers" },
    { '<Leader>s/', function() Snacks.picker.search_history() end, desc = "Search History" },
    { "<Leader>sa", function() Snacks.picker.autocmds() end, desc = "Autocmds" },
    { "<Leader>sb", function() Snacks.picker.lines() end, desc = "Buffer Lines" },
    { "<Leader>sc", function() Snacks.picker.command_history() end, desc = "Command History" },
    { "<Leader>sC", function() Snacks.picker.commands() end, desc = "Commands" },
    { "<Leader>sd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
    { "<Leader>sD", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },
    { "<Leader>sH", function() Snacks.picker.highlights() end, desc = "Highlights" },
    { "<Leader>si", function() Snacks.picker.icons() end, desc = "Icons" },
    { "<Leader>sj", function() Snacks.picker.jumps() end, desc = "Jumps" },
    { "<Leader>sk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
    { "<Leader>sl", function() Snacks.picker.loclist() end, desc = "Location List" },
    { "<Leader>sm", function() Snacks.picker.marks() end, desc = "Marks" },
    { "<Leader>sM", function() Snacks.picker.man() end, desc = "Man Pages" },
    { "<Leader>sp", function() Snacks.picker.lazy() end, desc = "Search for Plugin Spec" },
    { "<Leader>sq", function() Snacks.picker.qflist() end, desc = "Quickfix List" },
    { "<Leader>sR", function() Snacks.picker.resume() end, desc = "Resume" },
    { "<Leader>su", function() Snacks.picker.undo() end, desc = "Undo History" },
    { "<Leader>uC", function() Snacks.picker.colorschemes() end, desc = "Colorschemes" },
    -- LSP
    { "gd", function() Snacks.picker.lsp_definitions() end, desc = "Goto Definition" },
    { "gD", function() Snacks.picker.lsp_declarations() end, desc = "Goto Declaration" },
    { "gr", function() Snacks.picker.lsp_references() end, nowait = true, desc = "References" },
    { "gI", function() Snacks.picker.lsp_implementations() end, desc = "Goto Implementation" },
    { "gy", function() Snacks.picker.lsp_type_definitions() end, desc = "Goto T[y]pe Definition" },
    { "<Leader>ss", function() Snacks.picker.lsp_symbols() end, desc = "LSP Symbols" },
    { "<Leader>sS", function() Snacks.picker.lsp_workspace_symbols() end, desc = "LSP Workspace Symbols" },
    { "gai", function() Snacks.picker.lsp_incoming_calls() end, desc = "C[a]lls Incoming", has = "callHierarchy/incomingCalls" },
    { "gao", function() Snacks.picker.lsp_outgoing_calls() end, desc = "C[a]lls Outgoing", has = "callHierarchy/outgoingCalls" },
    -- buffers
    { "<Leader>bd", function() Snacks.bufdelete() end, desc = "Delete buffer", mode = { "n" }, },
    { "<Leader>bo", function() Snacks.bufdelete.other() end, desc = "Delete other buffers", mode = { "n" }, },
    -- terminal
    { "<Leader>fT", function() Snacks.terminal() end, desc = "Terminal (cwd)", mode = "n", },
    { "<Leader>ft", function() Snacks.terminal(nil, { cwd = vim.fn.getcwd() }) end, desc = "Terminal (Root Dir)",  mode = "n", },
    { "<c-:>",  function() Snacks.terminal(nil, { cwd = vim.fn.getcwd() }) end, desc = "Terminal (Root Dir)", mode = "n", },
    { "<c-/>",      function() Snacks.terminal() end, desc = "Toggle Terminal" },
    { "<c-_>", function() Snacks.terminal(nil, { cwd = vim.fn.getcwd() }) end, desc = "which_key_ignore",  mode = "n", },
    -- Other
    { "<Leader>z",  function() Snacks.zen() end, desc = "Toggle Zen Mode" },
    { "<Leader>Z",  function() Snacks.zen.zoom() end, desc = "Toggle Zoom" },
    { "<Leader>.",  function() Snacks.scratch() end, desc = "Toggle Scratch Buffer" },
    { "<Leader>S",  function() Snacks.scratch.select() end, desc = "Select Scratch Buffer" },
    { "<Leader>n",  function() Snacks.notifier.show_history() end, desc = "Notification History" },
    { "<Leader>bd", function() Snacks.bufdelete() end, desc = "Delete Buffer" },
    { "<Leader>cR", function() Snacks.rename.rename_file() end, desc = "Rename File" },
    { "<Leader>gB", function() Snacks.gitbrowse() end, desc = "Git Browse", mode = { "n", "v" } },
    { "<Leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
    { "<Leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss All Notifications" },
    { "<c-_>",      function() Snacks.terminal() end, desc = "which_key_ignore" },
    { "]]",         function() Snacks.words.jump(vim.v.count1) end, desc = "Next Reference", mode = { "n", "t" } },
    { "[[",         function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev Reference", mode = { "n", "t" } },
    {
      "<Leader>N",
      desc = "Neovim News",
      function()
        Snacks.win({
          file = vim.api.nvim_get_runtime_file("doc/news.txt", false)[1],
          width = 0.6,
          height = 0.6,
          wo = {
            spell = false,
            wrap = false,
            signcolumn = "yes",
            statuscolumn = " ",
            conceallevel = 3,
          },
        })
      end,
    }
}
-- stylua: ignore end
for _, map in ipairs(keymaps) do
  local opts = { desc = map.desc }
  if map.silent ~= nil then
    opts.silent = map.silent
  end
  if map.noremap ~= nil then
    opts.noremap = map.noremap
  else
    opts.noremap = true
  end
  if map.expr ~= nil then
    opts.expr = map.expr
  end

  local mode = map.mode or "n"
  vim.keymap.set(mode, map[1], map[2], opts)
end
