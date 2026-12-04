return {
        -- fuzzyfind for file searching
    {
        "junegunn/fzf",
        lazy = false,
    },
    {
        "junegunn/fzf.vim" ,
        lazy = false,
        priority = 10,
        config = function()
            --vim.keymap.set("n", "<leader>F", vim.cmd('call fzf#vim#grep("grep", {"options": "--exact"})'))
        end
    },
}
