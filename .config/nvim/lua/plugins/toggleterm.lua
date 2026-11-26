return {
    "akinsho/toggleterm.nvim",
    cmd = "ToggleTerm",
    opts = {},
    keys = {
        { "<Leader>of", "<cmd>1ToggleTerm direction=float<CR>", desc = "Toggle Floating Terminal", mode = { "n", "t" } },
        { "<Leader>ob", "<cmd>2ToggleTerm direction=horizontal<CR>", desc = "Toggle Bottom Terminal", mode = { "n", "t" } },
        { "<Leader>or", "<cmd>3ToggleTerm direction=vertical<CR>", desc = "Toggle Right Terminal", mode = { "n", "t" } },
    },
}
