return {
  'nvim-tree/nvim-tree.lua',
  dependencies = {
    'nvim-tree/nvim-web-devicons',
  },
  config = {},
  keys = {
    { '<leader>e', '<cmd>NvimTreeToggle<cr>', desc = 'Nvim Tree Toggle' },
    { '<leader>o', '<cmd>NvimTreeFocus<cr>', desc = 'Nvim Tree Focus' },
  },
}
