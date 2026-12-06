-- Catppuccin
vim.pack.add { "https://github.com/catppuccin/nvim" }

require("catppuccin").setup {
    transparent_background = true,
    float = { transparent = true },
    color_overrides = {
        mocha = {
            -- swap blue and mauve
            blue = "#cba6f7",
            mauve = "#89b4fa",
        },
    },
    custom_highlights = function(colors)
        return {
            -- Line numbers
            LineNr = { fg = colors.blue },
            LineNrAbove = { fg = colors.overlay1 },
            LineNrBelow = { fg = colors.overlay1 },

            -- Whitespace
            Whitespace = { fg = colors.surface2 },
            SnacksIndent = { fg = colors.overlay0 },
            SnacksIndentScope = { fg = colors.blue },

            -- Context menus
            Pmenu = { bg = colors.surface0 },
            PmenuSel = { bg = colors.surface1 },
            DropBarMenuNormalFloat = { bg = colors.surface0 },
            DropBarMenuCurrentContext = { bg = colors.surface1 },

            -- Cokeline
            TabLineSel = { fg = colors.surface0, bg = colors.blue },
            TabLine = { fg = colors.overlay0, bg = "NONE" },

            -- Window separator
            WinSeparator = { fg = colors.overlay0 },
        }
    end,
    integrations = {
        dropbar = { enabled = true },
        noice = true,
        blink_cmp = { style = "bordered" },
        gitsigns = true,
    },
}

vim.cmd.colorscheme "catppuccin-mocha"

-- Lualine
vim.pack.add {
    "https://github.com/nvim-lualine/lualine.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
}

require("lualine").setup {
    options = {
        theme = "catppuccin-nvim",
        component_separators = "│",
        section_separators = { left = "", right = "" },
    },
    sections = {
        lualine_a = {
            {
                "mode",
                separator = { left = "", right = "" },
            },
        },
        lualine_c = {
            "filename",
            {
                "macro",
                fmt = function()
                    local reg = vim.fn.reg_recording()
                    if reg ~= "" then
                        return "Recording @" .. reg
                    end
                    return nil
                end,
                draw_empty = false,
            },
        },
        lualine_z = {
            {
                "location",
                separator = { left = "", right = "" },
            },
        },
    },
}

vim.api.nvim_create_autocmd("RecordingEnter", { callback = function() require("lualine").refresh() end })
vim.api.nvim_create_autocmd("RecordingLeave", { callback = function() require("lualine").refresh() end })

-- Cokeline
vim.pack.add {
    "https://github.com/willothy/nvim-cokeline",
    "https://github.com/nvim-tree/nvim-web-devicons",
}

local get_hex = require("cokeline.hlgroups").get_hl_attr

require("cokeline").setup {
    show_if_buffers_are_at_least = 2,
    components = {
        {
            text = function(buffer)
                return buffer.is_focused and "" or " "
            end,
            fg = get_hex("TabLineSel", "bg"),
            bg = "NONE",
        },
        {
            text = function(buffer)
                return buffer.devicon.icon
            end,
            fg = function(buffer)
                return buffer.is_focused and get_hex("TabLineSel", "fg") or buffer.devicon.color
            end,
        },
        {
            text = function(buffer) return buffer.filename .. " " end,
            bold = function(buffer) return buffer.is_focused end,
        },
        {
            text = function(buffer)
                return buffer.is_modified and "" or "󰅖"
            end,
            on_click = function(_, _, _, _, buffer)
                require("snacks").bufdelete(buffer)
            end,
        },
        {
            text = function(buffer)
                return buffer.is_focused and "" or " "
            end,
            fg = get_hex("TabLineSel", "bg"),
            bg = "NONE",
        },
    },
}

vim.keymap.set("n", "<Tab>", "<Plug>(cokeline-focus-next)")
vim.keymap.set("n", "<S-Tab>", "<Plug>(cokeline-focus-prev)")
vim.keymap.set("n", "<M-Tab>", "<Plug>(cokeline-switch-next)")
vim.keymap.set("n", "<M-S-Tab>", "<Plug>(cokeline-switch-prev)")

-- Dropbar
vim.pack.add {
    "https://github.com/Bekaboo/dropbar.nvim",
    "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
}

require("dropbar").setup()

-- Noice
vim.pack.add {
    "https://github.com/folke/noice.nvim",
    "https://github.com/MunifTanjim/nui.nvim",
}

require("noice").setup {
    lsp = {
        hover = {
            enabled = true,
        },
    },
    views = {
        hover = {
            border = {
                style = "rounded",
            },
            position = {
                row = 0,
            },
        },
    },
}

-- Gitsigns
vim.pack.add { "https://github.com/lewis6991/gitsigns.nvim" }

require("gitsigns").setup()

-- Marks
vim.pack.add { "https://github.com/chentoast/marks.nvim" }

require("marks").setup()
