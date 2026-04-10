return {
  'nvim-tree/nvim-tree.lua',
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },
  config = true,
  opts = {
    renderer = {
      hidden_display = 'all',
    },
    filters = {
      git_ignored = true,
      dotfiles = true,
    },
  },
  keys = {
    { '<leader>e', '<cmd>NvimTreeToggle<cr>', desc = 'Nvim Tree Toggle' },
    { '<leader>o', '<cmd>NvimTreeFocus<cr>', desc = 'Nvim Tree Focus' },
  },
}
