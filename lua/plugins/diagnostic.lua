-- Trouble
vim.pack.add { gh "folke/trouble.nvim" }

require("trouble").setup {
    auto_close = true,
}

vim.keymap.set("n", "<leader>d", "<cmd>Trouble diagnostics toggle<cr>")

-- Tiny Inline Diagnostic
vim.pack.add { gh "rachartier/tiny-inline-diagnostic.nvim" }

require("tiny-inline-diagnostic").setup {
    preset = "powerline",
}

vim.diagnostic.config {
    virtual_text = false,
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "●",
            [vim.diagnostic.severity.WARN] = "●",
            [vim.diagnostic.severity.INFO] = "●",
            [vim.diagnostic.severity.HINT] = "●",
        },
    },
}
