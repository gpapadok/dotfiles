return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",

  config = function()
    local parsers = { "lua", "python", "markdown", "php", "go", "javascript", "typescript", "tsx", "vue" }
    require("nvim-treesitter").install(parsers)

    local filetypes = {
      "lua", "python", "markdown", "php", "go", "vue",
      "javascript", "javascriptreact", "typescript", "typescriptreact",
    }
    vim.api.nvim_create_autocmd("FileType", {
      pattern = filetypes,
      callback = function()
        vim.treesitter.start()
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
