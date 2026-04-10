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
  end,
  keys = {
    {
      '<C-h>',
      function()
        require('smart-splits').move_cursor_left()
      end,
      mode = { 'n', 't' },
      desc = 'Move focus to the left window',
    },
    {
      '<C-l>',
      function()
        require('smart-splits').move_cursor_right()
      end,
      mode = { 'n', 't' },
      desc = 'Move focus to the right window',
    },
    {
      '<C-j>',
      function()
        require('smart-splits').move_cursor_down()
      end,
      mode = { 'n', 't' },
      desc = 'Move focus to the down window',
    },
    {
      '<C-k>',
      function()
        require('smart-splits').move_cursor_up()
      end,
      mode = { 'n', 't' },
      desc = 'Move focus to the up window',
    },
    -- The keymaps for resizing conflict with Ctrl+ArrowKey cursor navigation in the terminal, so we only enable
    -- them in normal mode.
    {
      '<C-Up>',
      function()
        require('smart-splits').resize_up()
      end,
      desc = 'Resize split up',
    },
    {
      '<C-Down>',
      function()
        require('smart-splits').resize_down()
      end,
      desc = 'Resize split down',
    },
    {
      '<C-Left>',
      function()
        require('smart-splits').resize_left()
      end,
      desc = 'Resize split left',
    },
    {
      '<C-Right>',
      function()
        require('smart-splits').resize_right()
      end,
      desc = 'Resize split right',
    },
  },
}
