return {
  'mrjones2014/smart-splits.nvim',
  config = function()
    local ss = require 'smart-splits'

    ss.setup {
      default_amount = 2,

      ignored_buftypes = {
        'nofile',
        'quickfix',
        'prompt',
      },
      ignored_filetypes = { 'NvimTree' },
      at_edge = 'wrap',
      float_win_behavior = 'previous',
      move_cursor_same_row = false,
      cursor_follows_swapped_bufs = false,
      ignored_events = {
        'BufEnter',
        'WinEnter',
      },
      multiplexer_integration = false,
      disable_multiplexer_nav_when_zoomed = true,
      zellij_move_focus_or_tab = false,
      log_level = 'info',
      setup = function() end,
      set_default_multiplexer = function() end,
    }

    vim.keymap.set({ 'n', 't' }, '<C-h>', ss.move_cursor_left, { desc = 'Move focus to the left window' })
    vim.keymap.set({ 'n', 't' }, '<C-l>', ss.move_cursor_right, { desc = 'Move focus to the right window' })
    vim.keymap.set({ 'n', 't' }, '<C-j>', ss.move_cursor_down, { desc = 'Move focus to the lower window' })
    vim.keymap.set({ 'n', 't' }, '<C-k>', ss.move_cursor_up, { desc = 'Move focus to the upper window' })
    -- The keymaps for resizing conflict with Ctrl+ArrowKey cursor navigation in the terminal, so we only enable
    -- them in normal mode.
    vim.keymap.set({ 'n' }, '<C-Up>', ss.resize_up, { desc = 'Resize split up' })
    vim.keymap.set({ 'n' }, '<C-Down>', ss.resize_down, { desc = 'Resize split down' })
    vim.keymap.set({ 'n' }, '<C-Left>', ss.resize_left, { desc = 'Resize split left' })
    vim.keymap.set({ 'n' }, '<C-Right>', ss.resize_right, { desc = 'Resize split right' })
  end,
}
