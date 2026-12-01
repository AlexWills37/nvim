return {
    {
	"neanias/everforest-nvim",
	version = false,
	lazy = false,
	priority = 1000,
	config = function(_, opts)
            vim.cmd("colorscheme everforest")
	    require("everforest").setup(opts)
	    vim.keymap.set("n", "<leader>bg", function()
		local bg = vim.o.background
		vim.o.background = (bg == 'dark' and 'light' or 'dark')
	    end)
	end,
    },
}

