return {
  'nvim-telescope/telescope.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    { 'nvim-telescope/telescope-ui-select.nvim' },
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
      '<leader>fr',
      function()
        require('telescope.builtin').resume()
      end,
      desc = 'Telescope [R]esume',
    },
    {
      '<leader>fs',
      function()
        require('telescope.builtin').lsp_document_symbols()
      end,
      desc = 'Telescope Document [S]ymbols',
    },
    {
      '<leader>fS',
      function()
        require('telescope.builtin').lsp_workspace_symbols()
      end,
      desc = 'Telescope Workspace [S]ymbols',
    },
  },
}
