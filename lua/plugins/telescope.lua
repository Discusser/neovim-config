return {
  'nvim-telescope/telescope.nvim',
  version = '*',
  lazy = false, -- We need telescope-ui-select at startup
  dependencies = {
    'nvim-lua/plenary.nvim',
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    { 'nvim-telescope/telescope-ui-select.nvim' },
    'folke/todo-comments.nvim', -- We need todo-comments for :TodoTelescope
  },
  config = function()
    require('telescope').setup {
      extensions = {
        ['ui-select'] = {
          require('telescope.themes').get_dropdown {},
        },
      },
    }
    require('telescope').load_extension 'ui-select'
  end,
  keys = {
    {
      '<leader>ff',
      function()
        require('telescope.builtin').find_files()
      end,
      desc = 'Telescope [F]ind [F]iles',
    },
    {
      '<leader>fw',
      function()
        require('telescope.builtin').live_grep()
      end,
      desc = 'Telescope Live [G]rep',
    },
    {
      '<leader>fo',
      function()
        require('telescope.builtin').live_grep { grep_open_files = true, prompt_title = 'Live Grep in Open Files' }
      end,
      desc = 'Telescope Live Grep in [O]pen Files',
    },
    {
      '<leader>fb',
      function()
        require('telescope.builtin').buffers()
      end,
      desc = 'Telescope [B]uffers',
    },
    {
      '<leader>fh',
      function()
        require('telescope.builtin').help_tags()
      end,
      desc = 'Telescope [H]elp Tags',
    },
    {
      '<leader>fc',
      function()
        require('telescope.builtin').colorscheme()
      end,
      desc = 'Telescope [C]olorscheme',
    },
    {
      '<leader>fk',
      function()
        require('telescope.builtin').keymaps()
      end,
      desc = 'Telescope [K]eymaps',
    },
    {
      '<leader>fd',
      function()
        require('telescope.builtin').diagnostics()
      end,
      desc = 'Telescope [D]iagnostics',
    },
    {
      '<leader>fD',
      function()
        require('telescope.builtin').diagnostics { bufnr = 0 }
      end,
      desc = 'Telescope [D]iagnostics in current buffer',
    },
    {
      '<leader>fr',
      function()
        require('telescope.builtin').resume()
      end,
      desc = 'Telescope [R]esume',
    },
    {
      '<leader>ft',
      function()
        vim.cmd 'TodoTelescope'
      end,
      desc = 'Telescope [T]odo',
    },
  },
}
