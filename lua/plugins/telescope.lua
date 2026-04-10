return {
  'nvim-telescope/telescope.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    { 'nvim-telescope/telescope-ui-select.nvim' },
  },
  config = function()
    local builtin = require 'telescope.builtin'

    vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope [F]ind [F]iles' })
    vim.keymap.set('n', '<leader>fw', builtin.live_grep, { desc = 'Telescope Live [G]rep' })
    vim.keymap.set('n', '<leader>fo', function()
      builtin.live_grep { grep_open_files = true, prompt_title = 'Live Grep in Open Files' }
    end, { desc = 'Telescope Live Grep in [O]pen Files' })
    vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope [B]uffers' })
    vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope [H]elp Tags' })
    vim.keymap.set('n', '<leader>fc', builtin.colorscheme, { desc = 'Telescope [C]olorscheme' })
    vim.keymap.set('n', '<leader>fk', builtin.keymaps, { desc = 'Telescope [K]eymaps' })
    vim.keymap.set('n', '<leader>fd', builtin.diagnostics, { desc = 'Telescope [D]iagnostics' })
    vim.keymap.set('n', '<leader>fr', builtin.resume, { desc = 'Telescope [R]esume' })
    vim.keymap.set('n', '<leader>fs', builtin.lsp_document_symbols, { desc = 'Telescope Document [S]ymbols' })
    vim.keymap.set('n', '<leader>fS', builtin.lsp_workspace_symbols, { desc = 'Telescope Workspace [S]ymbols' })

    require('telescope').setup {
      extensions = {
        ['ui-select'] = {
          require('telescope.themes').get_dropdown {},
        },
      },
    }
    require('telescope').load_extension 'ui-select'
  end,
}
