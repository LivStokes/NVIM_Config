return {
    {
        -- Where download is from
        "stevearc/oil.nvim",

        -- Installs tree and file icons
        dependencies = { "nvim-tree/nvim-web-devicons" },

        -- Loads when Neovim starts
        lazy = false,

        -- Run all this code once oil has loaded
        config = function()
            require("oil").setup({

                -- Show all files including those starting with dot
                view_options = { show_hidden = true },
                
                --Floating window with rounded corners
				float = { border = "rounded", max_width = 0.6, max_height = 0.6 },

                -- Hide line numbers in the file list
				win_options = { number = false, relativenumber = false },

                -- Close tree with q
				keymaps = { ["q"] = { "actions.close", mode = "n" } },
            })

            -- Open parent directory in current window
            vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
            
            -- Open parent directory in floating window
            vim.keymap.set("n", "<space>-", require("oil").toggle_float, { desc = "Toggle floating file list" })
        end,
    },
}
