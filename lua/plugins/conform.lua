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
    -- formatters_by_ft = {
    -- c = { 'clang-format' },
    -- cmake = { 'cmake-format' },
    -- cpp = { 'clang-format' },
    -- json = { 'prettierd' },
    -- },

    format_on_save = function(_)
      return {
        timeout_ms = 500,
        lsp_format = 'fallback',
      }
    end,

    notify_on_error = true,
    log_level = vim.log.levels.ERROR,
  },
}
