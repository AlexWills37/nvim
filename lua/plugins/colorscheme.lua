return {
    {
        "rebelot/kanagawa.nvim",
        lazy = false, -- make sure we load this during startup if it is your main colorscheme
        priority = 1000, -- make sure to load this before all the other start plugins
        config = function()
          -- load the colorscheme here
          colors = {
                  theme = {
              	    all = {
              		    ui = {
              		    }
              	    }
                  }
          }
          -- vim.cmd("colorscheme kanagawa")
          vim.keymap.set("n", "<leader>bg", function()
          	local bg = vim.o.background
          	vim.o.background = (bg == 'dark' and 'light' or 'dark')
          end)
        end,
    },
    {
        "neanias/everforest-nvim",
        version = false,
        lazy = false,
        priority = 1000, -- make sure to load this before all the other start plugins
        -- Optional; default configuration will be used if setup isn't called.
        config = function(_, opts)
            vim.cmd("colorscheme everforest")
            require("everforest").setup(opts)
            vim.keymap.set("n", "<leader>cc", function()
                local scheme = vim.g.colors_name
                vim.cmd("colorscheme " .. (scheme == 'everforest' and 'kanagawa' or 'everforest'))
            end)
        end,
    },
}

