vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.o.clipboard = "unnamedplus"
vim.o.number = true
vim.o.relativenumber = true
vim.o.numberwidth = 4
vim.o.signcolumn = "yes"          -- stops text shifting when diagnostics appear
vim.o.scrolloff = 10
vim.o.wrap = false
vim.o.termguicolors = true

-- smear-cursor does not get along with an empty guicursor
-- vim.o.guicursor = ""

vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.smartindent = true

vim.o.swapfile = false
vim.o.backup = false
vim.o.undofile = true             -- undodir defaults to stdpath("state").."/undo"

vim.o.hlsearch = false
vim.o.incsearch = true
vim.o.ignorecase = true
vim.o.smartcase = true            -- a capital in the query makes it case-sensitive

vim.o.splitright = true
vim.o.splitbelow = true
vim.o.updatetime = 250

vim.o.foldmethod = "expr"         -- treesitter sets foldexpr (see plugins/treesitter.lua)
vim.o.foldlevelstart = 99         -- ...but don't open files folded shut
