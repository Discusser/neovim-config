return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  keys = {
    {
      '<leader>lf',
      function()
        require('conform').format { async = true }
      end,
      mode = '',
      desc = '[L]SP [F]ormat Buffer',
    },
  },

  opts = {
    formatters_by_ft = {
      c = { 'clang-format' },
      cmake = { 'cmake-format' },
      cpp = { 'clang-format' },
      json = { 'clang-format' },
      lua = { 'stylua' },
      python = { 'ruff' },
    },

    default_format_opts = {
      lsp_format = 'fallback',
    },

    format_on_save = { timeout_ms = 500 },

    notify_on_error = false,
    log_level = vim.log.levels.ERROR,

    -- Customize formatters
    formatters = {},
  },
}
