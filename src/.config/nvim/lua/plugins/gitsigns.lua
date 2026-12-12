return {
    "lewis6991/gitsigns.nvim",
    event = "BufWinEnter",
    config = function()
        require("gitsigns").setup {
            on_attach = function(bufnr)
                local gs = require "gitsigns"
                local function map(mode, l, r, opts)
                    opts = opts or {}
                    opts.buffer = bufnr
                    vim.keymap.set(mode, l, r, opts)
                end

                -- Navigation
                map("n", "]c", function()
                    if vim.wo.diff then
                        vim.cmd.normal { args = { vim.v.count1 .. "]c" }, bang = true }
                    else
                        gs.nav_hunk "next"
                    end
                end, { desc = "Next Git hunk" })

                map("n", "[c", function()
                    if vim.wo.diff then
                        vim.cmd.normal { args = { vim.v.count1 .. "[c" }, bang = true }
                    else
                        gs.nav_hunk "prev"
                    end
                end, { desc = "Previous Git hunk" })

                map("n", "<leader>gbl", function() gs.blame_line { full = true } end, { desc = "Git blame line" })
                map("n", "<leader>gd", gs.diffthis, { desc = "Git diff" })
            end,
            signs = {
                add = { text = "│" },
                change = { text = "│" },
                delete = { text = "_" },
                topdelete = { text = "‾" },
                changedelete = { text = "~" },
                untracked = { text = "┆" },
            },
            signcolumn = true, -- Toggle with `:Gitsigns toggle_signs`
            numhl = false, -- Toggle with `:Gitsigns toggle_numhl`
            linehl = false, -- Toggle with `:Gitsigns toggle_linehl`
            word_diff = false, -- Toggle with `:Gitsigns toggle_word_diff`
            watch_gitdir = {
                follow_files = true,
            },
            attach_to_untracked = true,
            current_line_blame = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
            current_line_blame_opts = {
                virt_text = true,
                virt_text_pos = "eol", -- 'eol' | 'overlay' | 'right_align'
                delay = 1000,
                ignore_whitespace = false,
            },
            current_line_blame_formatter = "   <author>, <author_time:%Y-%m-%d> - <summary>",
            sign_priority = 6,
            update_debounce = 100,
            status_formatter = nil, -- Use default
            max_file_length = 40000, -- Disable if file is longer than this (in lines)
            preview_config = {
                -- Options passed to nvim_open_win
                border = "single",
                style = "minimal",
                relative = "cursor",
                row = 0,
                col = 1,
            },
        }
    end,
}
