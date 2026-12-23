-- Utilities

return {
  -- ponytail: no call sites in the repo, candidate for deletion
  tbl_print = function(t)
    print(vim.inspect(t))
  end,

  keymaps_set = function(keys, opts)
    for _, km in pairs(keys) do
      vim.keymap.set(km[1], km[2], km[3], vim.tbl_extend('force', opts, km[4]))
    end
  end,

  -- ponytail: no call sites in the repo, candidate for deletion
  array_if = function(condition, map)
    if condition then
      return map
    else
      return {}
    end
  end,

  trim_trailing_whitespace = function()
    local view = vim.fn.winsaveview()
    vim.cmd('keeppatterns %s/[[:space:]]\\+$//e')
    vim.fn.winrestview(view)
  end,
}
