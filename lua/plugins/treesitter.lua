return {
  {
    'nvim-treesitter/nvim-treesitter',
    branch = 'master', -- TODO: Update when migrating to nvim 12
    build = ':TSUpdate',
    main = 'nvim-treesitter.configs', -- Sets main module to use for opts
    opts = {
      highlight = {
        enable = true,
      },
    },
  },
  {
    'nvim-treesitter/nvim-treesitter-context',
    dependencies = 'nvim-treesitter/nvim-treesitter',
    opts = {
      enable = true,
      multiline_threshold = 5,
    },
  },
  {
    'nvim-treesitter/nvim-treesitter-textobjects',
    dependencies = 'nvim-treesitter/nvim-treesitter',
  },
}
