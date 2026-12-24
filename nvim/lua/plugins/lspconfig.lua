return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "mason.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    vim.lsp.config('*', { capabilities = require('cmp_nvim_lsp').default_capabilities() })
  end,
}
