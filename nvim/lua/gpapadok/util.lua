-- Utilities

return {
  keymaps_set = function(keys, opts)
    for _, km in pairs(keys) do
      vim.keymap.set(km[1], km[2], km[3], vim.tbl_extend('force', opts, km[4]))
    end
  end,

  trim_trailing_whitespace = function()
    local view = vim.fn.winsaveview()
    vim.cmd('keeppatterns %s/[[:space:]]\\+$//e')
    vim.fn.winrestview(view)
  end,
}
