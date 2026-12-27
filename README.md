# nvim-min

A minimal Neovim config. Built for Neovim 0.12+, uses the built-in `vim.lsp.enable` / `vim.pack.add` APIs (no plugin manager), and installs cleanly inside sandbox containers produced by [`sialex-net/sandbox-claude`](https://github.com/sialex-net/sandbox-claude)'s `dev` stack.

## Requirements

- Neovim **0.12+** (uses `vim.pack` and `vim.lsp.enable`)
- `tree-sitter` CLI
- Language servers on `PATH`: `lua-language-server`, `vscode-json-language-server`, `tailwindcss-language-server`, `vtsls`, `yaml-language-server`, `bash-language-server`, `biome`, `oxlint`. The `sandbox-claude` dev stack installs all of these for you.

## Install

```sh
git clone --depth=1 https://github.com/sialex-net/nvim-min ~/.config/nvim
nvim   # plugins and treesitter parsers install on first launch
```

## Update

New sandboxes pull the latest `main` at container-creation time. For an already-running sandbox, update the clone in place:

```sh
cd ~/.config/nvim && git pull --depth=1
```

## Layout

```
init.lua                  bootstrap: clipboard, leader, require config/plugins
lua/config/               core options, keymaps, LSP enable list, diagnostics, statusline
lua/plugins/              one file per plugin: vim.pack.add + setup + keymaps
lsp/<server>.lua          per-server LSP config, picked up by vim.lsp.enable
nvim-pack-lock.json       vim.pack lockfile (pinned plugin commits)
```

## What's in it

**Plugins** (via `vim.pack.add`, pinned by `nvim-pack-lock.json`): blink.cmp, codediff, conform, diffview, flash, gitsigns, grug-far, markdown-preview, mini.pairs, mini.surround, neogit, noice, nvim-cokeline, nvim-treesitter (+ textobjects), nvim-web-devicons, plenary, render-markdown, snacks, tokyonight, which-key, yanky.

**LSP servers enabled** (via `vim.lsp.enable` in `lua/config/lsp.lua`): bashls, biome, cssls, html, jsonls, lua_ls, oxlint, tailwindcss, vtsls, yamlls.

**Formatting**: `conform.nvim`. Project-local tools (`oxfmt`, `biome-check`, `stylua`, `taplo`) are preferred; LSP formatting is the fallback.

## Clipboard / OSC 52 notes

`init.lua` configures OSC 52 as the clipboard provider so yank and paste sync through the terminal emulator, no `xclip`/`pbcopy` needed. `lua/config/options.lua` then sets `vim.opt.clipboard` to `unnamedplus` when no SSH session is detected (so every `y`/`p` routes through `+`), or empty when `SSH_TTY` is set (keeping default register behaviour; explicit `"+y`/`"+p` still uses OSC 52).

Tested with Ghostty on macOS. Other terminals that implement OSC 52 bidirectionally (iTerm2, Terminal.app on recent macOS, etc.) should work the same way. A terminal multiplexer on the *outer* side of the connection (tmux or zellij running on your Mac, between the terminal and the remote) is a historically flaky OSC 52 relay — prefer running multiplexers *inside* the remote instead.

## Credits

Patterns and code were borrowed and adapted from:

- [LazyVim](https://github.com/LazyVim/LazyVim) — Apache-2.0
- [tduyng/nvim](https://gitlab.com/tduyng/nvim) — MIT

Thanks to both.

## License

MIT. See [LICENSE](LICENSE).
