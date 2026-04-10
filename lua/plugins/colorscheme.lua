return {
  'sainnhe/gruvbox-material',
  lazy = false,
  priority = 1000,
  config = function()
    vim.g.gruvbox_material_background = 'medium'
    vim.g.gruvbox_material_foreground = 'material'
    vim.g.gruvbox_material_dim_inactive_windows = 1
    vim.cmd.colorscheme 'gruvbox-material'

    local colors = {
      Error = vim.api.nvim_get_hl(0, { name = 'DiagnosticError' }).fg,
      Warn = vim.api.nvim_get_hl(0, { name = 'DiagnosticWarn' }).fg,
      Info = vim.api.nvim_get_hl(0, { name = 'DiagnosticInfo' }).fg,
      Hint = vim.api.nvim_get_hl(0, { name = 'DiagnosticHint' }).fg,
    }

    for level, color in pairs(colors) do
      vim.api.nvim_set_hl(0, 'DiagnosticVirtualText' .. level, { fg = color, italic = true })
      vim.api.nvim_set_hl(0, 'DiagnosticSign' .. level, { fg = color })
    end
  end,
}
