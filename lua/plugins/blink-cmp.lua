return {
    'saghen/blink.cmp',
    dependencies = {
        'saghen/blink.lib',
        'rafamadriz/friendly-snippets',
    },
    build = function()
        require('blink.cmp').build():pwait()
    end,

    ---@module 'blink.cmp'
    ---@type blink.cmp.Config
    opts = {
        keymap = {
            preset = 'default',
            -- ['<C-j>'] = { 'select_next', 'fallback' },
            -- ['<C-k>'] = { 'select_prev', 'fallback' },
            ['<Tab>'] = {
                function(cmp)
                    if cmp.snippet_active() then return cmp.accept()
                    else return cmp.select_and_accept() end
                end,
                'snippet_forward',
                'fallback'
            },
        },
        completion = { 
            documentation = { auto_show = true },
            ghost_text = { enabled = true },
        },
        sources = { default = { 'lsp', 'path', 'snippets' } },
        fuzzy = { implementation = 'lua' },
    },
}
