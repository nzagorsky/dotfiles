return {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd = { "ToggleTerm", "ToggleTermToggleAll", "TermExec", "TermNew", "TermSelect" },
    -- ToggleTerm's command parser still uses the deprecated table form of vim.validate.
    keys = {
        {
            "<a-j>",
            function() require("toggleterm").toggle(vim.v.count) end,
            desc = "Toggle Terminal",
        },
        {
            "<a-j>",
            function()
                vim.cmd.stopinsert()
                require("toggleterm").toggle()
            end,
            mode = "i",
            desc = "Toggle Terminal",
        },
    },

    opts = {
        direction = "float",
        on_open = function(term)
            local options = vim.wo[term.window][0]
            options.foldmethod = "manual"
            options.foldtext = "foldtext()"
            vim.keymap.set("t", "<a-j>", function() require("toggleterm").toggle() end, {
                buffer = term.bufnr,
                desc = "Toggle Terminal",
            })
        end,
    },
}
