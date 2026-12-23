vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Helpers
local helpers = require("gpapadok.util")

-- Keymaps
local keys = require("gpapadok.keymaps")
helpers.keymaps_set(keys.keymaps, keys.default_opts)

-- General configuration
local config = require("gpapadok.config")
vim.diagnostic.config(config.diagnostic_config)

vim.lsp.enable(config.language_servers)

for _, autocommand in ipairs(config.autocommands) do
  vim.api.nvim_create_autocmd(autocommand[1], autocommand[2])
end

-- Lazy
require("gpapadok.lazy")

-- Options
local options = require("gpapadok.options")
for k, v in pairs(options) do
  vim.opt[k] = v
end
