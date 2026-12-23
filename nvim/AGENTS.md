# Neovim (lazy.nvim)

- Entry point: `nvim/init.lua` → `nvim/lua/gpapadok/init.lua`.
- `lua/gpapadok/config.lua` is the place to change: enabled LSP servers, diagnostic display, and buffer-write autocommands. The LSP server list is unconditional — every server listed in `language_servers` is enabled on all machines.
- Everywhere under `nvim/`, prefer declarative, data-oriented code: describe things as tables of data and keep the code that applies them (API calls, side effects) separate, so entries are easy to modify. Examples: `config.lua` only returns a table that `init.lua` applies; `plugins/nvim-dap.lua` loops over a table of signs.
- LSP servers are configured individually under `nvim/after/lsp/<server>.lua`, so they override `nvim-lspconfig`'s defaults (new-style `vim.lsp.config`/`vim.lsp.enable`, not `lspconfig`-managed setup calls) and enabled via the `language_servers` list in `config.lua`. A server in the list with no file under `nvim/after/lsp/` falls back to the config `nvim-lspconfig` ships (that's how `pyright`, `intelephense`, `gopls`, and `vue_ls` work).
- Plugins live under `lua/plugins/*.lua`, one file per plugin, auto-imported by `lazy.lua`.
- Format Lua with `stylua` (config in `stylua.toml`).
- `nvim/lazy-lock.json` is a generated lockfile (plugin versions) — don't hand-edit; it updates when lazy.nvim syncs plugins.
