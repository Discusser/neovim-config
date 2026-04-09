-- [[ Global options ]]

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.termguicolors = true

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.g.have_nerd_font = true

-- [[ Setting options ]]

-- Line numbering
vim.o.number = true
vim.o.relativenumber = true

-- Enable mouse usage
vim.o.mouse = "a"

-- TODO: Change?
vim.o.showmode = true

-- Sync clipboard between OS and neovim
vim.schedule(function()
	vim.o.clipboard = "unnamedplus"
end)

-- TODO: Change?
vim.o.breakindent = true

-- Persist undo/redo history after closing files
vim.o.undofile = true

-- Case insensitive searching
vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.signcolumn = "yes"

vim.o.updatetime = 500
vim.o.timeoutlen = 300

vim.o.splitright = true
vim.o.splitbelow = true

-- TODO: Change?
vim.o.list = true
vim.opt.listchars = { tab = "» ", nbsp = "␣" }

vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.smarttab = true
vim.o.expandtab = true

-- Live preview for substitute command
vim.o.inccommand = "split"

-- Highlight the line that the cursor is on
vim.o.cursorline = true

-- Minimum number of lines above and below the cursor
vim.o.scrolloff = 10

vim.o.confirm = true

-- [[ Keymaps ]]

vim.keymap.set("n", "<Esc>", "<Cmd>nohlsearch<CR>")

vim.diagnostic.config({
	update_in_insert = true,
	severity_sort = true,
	float = { border = "rounded", source = true },
	underline = { severity = { min = vim.diagnostic.severity.WARN } }, -- TODO: Change?
	-- TODO: Change?
	virtual_text = false,
	virtual_lines = true,

	jump = { float = true },
})

vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

-- [[ Autocommands ]]

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking text",
	group = vim.api.nvim_create_augroup("disc-highlight-yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

vim.cmd.colorscheme("habamax")

require("config.lazy")
