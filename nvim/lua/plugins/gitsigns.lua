local signs = {
  add = { text = "|" },
  change = { text = "|" },
  delete = { text = "_" },
  topdelete = { text = "‾" },
  untracked = { text = "|" },
}

return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    signs = signs,
    signs_staged = signs,
    current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",
    on_attach = function(bufnr)
      local gitsigns = require('gitsigns')

      for lhs, direction in pairs({ [']c'] = 'next', ['[c'] = 'prev' }) do
        vim.keymap.set('n', lhs, function()
          if vim.wo.diff then
            vim.cmd.normal({ lhs, bang = true })
          else
            gitsigns.nav_hunk(direction)
          end
        end, { buffer = bufnr, desc = 'Gitsigns - ' .. direction .. ' hunk' })
      end
    end,
  },
  keys = {
    { '<leader>gb', '<cmd>Gitsigns blame<cr>', desc = 'Gitsigns - blame', mode = 'n' },
    { '<leader>gs', '<cmd>Gitsigns stage_hunk<cr>', desc = 'Gitsigns - stage hunk', mode = 'n' },
    { '<leader>gr', '<cmd>Gitsigns reset_hunk<cr>', desc = 'Gitsigns - reset hunk', mode = 'n' },
    { '<leader>gs', ':Gitsigns stage_hunk<cr>', desc = 'Gitsigns - stage hunk', mode = 'v' },
    { '<leader>gr', ':Gitsigns reset_hunk<cr>', desc = 'Gitsigns - reset hunk', mode = 'v' },
    { '<leader>gS', '<cmd>Gitsigns stage_buffer<cr>', desc = 'Gitsigns - stage buffer', mode = 'n' },
    { '<leader>gR', '<cmd>Gitsigns reset_buffer<cr>', desc = 'Gitsigns - reset buffer', mode = 'n' },
    { '<leader>gp', '<cmd>Gitsigns preview_hunk<cr>', desc = 'Gitsigns - preview hunk', mode = 'n' },
    { '<leader>gi', '<cmd>Gitsigns preview_hunk_inline<cr>', desc = 'Gitsigns - preview hunk inline', mode = 'n' },
    { '<leader>gB', '<cmd>Gitsigns blame_line --full<cr>', desc = 'Gitsigns - blame line', mode = 'n' },
    { '<leader>gd', '<cmd>Gitsigns diffthis<cr>', desc = 'Gitsigns - diff this', mode = 'n' },
    { '<leader>gD', '<cmd>Gitsigns diffthis ~<cr>', desc = 'Gitsigns - diff this ~', mode = 'n' },
    { '<leader>gq', '<cmd>Gitsigns setqflist<cr>', desc = 'Gitsigns - setqflist', mode = 'n' },
    { '<leader>gQ', '<cmd>Gitsigns setqflist all<cr>', desc = 'Gitsigns - setqflist all', mode = 'n' },
    { '<leader>gt', '<cmd>Gitsigns toggle_current_line_blame<cr>', desc = 'Gitsigns - toggle current line blame', mode = 'n' },
    { '<leader>gT', '<cmd>Gitsigns toggle_word_diff<cr>', desc = 'Gitsigns - toggle word diff', mode = 'n' },
  },
}
