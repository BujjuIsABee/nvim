-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Whitespace
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4

-- Appearance
vim.opt.fillchars = { eob = " " }
vim.opt.listchars = { tab = "»»", space = "⋅", trail = "•", eol = "⮐" }
vim.opt.laststatus = 3

-- Keybinds
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.keymap.set("n", "<leader>sn", "<cmd>set relativenumber!<cr>")
vim.keymap.set("n", "<leader>sw", "<cmd>set list!<cr>")
vim.keymap.set("n", "gca", vim.lsp.buf.code_action)
