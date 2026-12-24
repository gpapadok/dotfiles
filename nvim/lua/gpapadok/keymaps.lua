return {
  keymaps = {
    { "n", "<leader>w", "<cmd>write<cr>", { desc = "Save" } },
    { "n", "<leader>s", "<cmd>restart<cr>", { desc = "Restart Neovim" } },

    { { "v", "x" }, "gy", '"+y', { desc = "Yank to clipboard" } },
    { { "n", "x" }, "gp", '"+p', { desc = "Paste from clipboard" } },

    { "n", "<Tab>", "<cmd>bn<cr>", { desc = "Next buffer" } },
    { "n", "<S-Tab>", "<cmd>bp<cr>", { desc = "Previous buffer" } },
    { "n", "gD", vim.lsp.buf.declaration, { desc = "Go to declaration" } },
    { { "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "See available code actions"} },
    { "n", "<leader>rn", vim.lsp.buf.rename, { desc = "Smart rename" } },
    { "n", "<leader>df", vim.diagnostic.open_float, { desc = "Show line diagnostics" } },
    { "n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "Go to previous diagnostic" } },
    { "n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, { desc = "Go to next diagnostic" } },
    { "n", "<leader>rs", ":lsp restart<cr>", { desc = "Restart LSP" } },

    { "v", "<leader>l", ":lua<cr>", { desc = "Evaluate selection as lua" } },
    { "n", "<leader>h", ":h ", { desc = "Help", silent = false } },
  },
  default_opts = { silent = true },
}
