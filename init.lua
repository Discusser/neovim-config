-- [[ Global options ]]

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.termguicolors = true

vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.g.have_nerd_font = true

-- [[ Setting options ]]

-- Line numbering
vim.o.number = true
vim.o.relativenumber = true

-- Enable mouse usage
vim.o.mouse = 'a'

-- TODO: Change?
vim.o.showmode = true

-- Sync clipboard between OS and neovim
vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)

-- Persist undo/redo history after closing files
vim.o.undofile = true

-- Case insensitive searching
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.signcolumn = 'yes'

vim.o.updatetime = 500
vim.o.timeoutlen = 300

vim.o.splitright = true
vim.o.splitbelow = true

-- TODO: Change?
vim.o.list = true
vim.opt.listchars = { tab = '» ', nbsp = '␣' }

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.smarttab = true
vim.o.expandtab = true

-- Live preview for substitute command
vim.o.inccommand = 'split'

-- Highlight the line that the cursor is on
vim.o.cursorline = true

-- Minimum number of lines above and below the cursor
vim.o.scrolloff = 10

vim.o.confirm = true

-- [[ Keymaps ]]

vim.keymap.set('n', '<Esc>', '<Cmd>nohlsearch<CR>')

vim.diagnostic.config {
  update_in_insert = true,
  severity_sort = true,
  float = { border = 'rounded', source = true },
  underline = { severity = { min = vim.diagnostic.severity.WARN } }, -- TODO: Change?
  virtual_text = true,

  jump = { float = true },
}

vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open Diagnostic [Q]uickfix List' })
vim.keymap.set('n', '<leader>ld', vim.diagnostic.open_float, { desc = '[L]SP Open [D]iagnostics in Float' })

-- [[ Autocommands ]]

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking text',
  group = vim.api.nvim_create_augroup('disc-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

vim.api.nvim_create_autocmd('ExitPre', {
  pattern = '*',
  callback = function(_)
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_get_option_value('buftype', { buf = buf }) == 'terminal' then
        vim.api.nvim_buf_delete(buf, { force = true })
      end
    end
  end,
})

vim.cmd.colorscheme 'habamax'

require 'config.lazy'
require 'config.lsp'
