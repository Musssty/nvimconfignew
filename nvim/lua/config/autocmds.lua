-- tabs, 8 wide, for C-family and Lua
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("tab_indent", { clear = true }),
  pattern = { "c", "cpp", "lua" },
  callback = function(args)
    local bo = vim.bo[args.buf]
    bo.tabstop = 8
    bo.shiftwidth = 8
    bo.expandtab = false
    bo.autoindent = true
    bo.copyindent = true
    bo.preserveindent = true
  end,
})

-- briefly highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("yank_highlight", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- terminal-mode keymaps (applies to toggleterm and :terminal alike)
vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("term_keymaps", { clear = true }),
  pattern = "term://*",
  callback = function()
    local opts = { buffer = 0 }
    -- note: this eats <esc> inside TUIs like lazygit. Use <C-\><C-n> there.
    vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], opts)
    vim.keymap.set("t", "<C-Left>", [[<Cmd>wincmd h<CR>]], opts)
    vim.keymap.set("t", "<C-Down>", [[<Cmd>wincmd j<CR>]], opts)
    vim.keymap.set("t", "<C-Up>", [[<Cmd>wincmd k<CR>]], opts)
    vim.keymap.set("t", "<C-Right>", [[<Cmd>wincmd l<CR>]], opts)
  end,
})
