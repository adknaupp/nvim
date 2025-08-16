--- ^W D = show diagnostic message
--- Shift-K = hover

vim.opt.number = true
vim.opt.wrap = false
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.swapfile = false
vim.o.signcolumn = "yes" --- stop signcolumn from toggling in and out
vim.g.mapleader = " "
vim.o.winborder = "rounded" --- otherwise, no border

vim.keymap.set('n', '<leader>s', ':update<CR> :source<CR>')
vim.keymap.set('n', '<leader>q', ':quit<CR>')
vim.keymap.set('n', '<leader>fm', vim.lsp.buf.format)
vim.keymap.set('n', '<leader>b', '<C-o>') --- jump back
vim.keymap.set('n', '<leader>f', '<C-i>') --- jump forward
vim.keymap.set('n', '<leader>h', '<C-w>h')
vim.keymap.set('n', '<leader>j', '<C-w>j')
vim.keymap.set('n', '<leader>k', '<C-w>k')
vim.keymap.set('n', '<leader>l', '<C-w>l')

vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig"
})

vim.lsp.enable({ "lua_ls" })
vim.lsp.config("lua_ls", { settings = { Lua = { workspace = { library = vim.api.nvim_get_runtime_file("", true), } } } }) --- tap into vim library for lsp
