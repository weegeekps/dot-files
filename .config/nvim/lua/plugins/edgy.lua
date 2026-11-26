local function toggleterm_direction(direction)
    return function(buf, win)
        local id = vim.b[buf].toggle_number
        if not id or vim.api.nvim_win_get_config(win).relative ~= "" then
            return false
        end
        local term = require("toggleterm.terminal").get(id)
        return term ~= nil and term.direction == direction
    end
end

return {
    "folke/edgy.nvim",
    event = "VeryLazy",
    init = function()
        vim.opt.laststatus = 3
        vim.opt.splitkeep = "screen"
    end,
    opts = {
        animate = { enabled = true },
        bottom = {
            {
                ft = "toggleterm",
                title = "Terminal",
                size = { height = 0.5 },
                filter = toggleterm_direction("horizontal"),
            },
            {
                ft = "trouble",
                title = "Trouble",
                size = { height = 0.3 },
            },
            bottom = {
                { ft = "dapui_scopes", title = "Scopes", size = { height = 0.3 } },
                { ft = "dapui_breakpoints", title = "Breakpoints", size = { height = 0.3 } },
                { ft = "dapui_watches", title = "Watches", size = { height = 0.3 } },
                { ft = "dapui_console", title = "Console", size = { height = 0.3 } },
                { ft = "dap-repl", title = "REPL", size = { height = 0.3 } },
                { ft = "dapui_stacks", title = "Stacks", size = { height = 0.3 } },
                { ft = "trouble", title = "Trouble", size = { height = 0.3 } },
            },
        },
        right = {
            {
                ft = "toggleterm",
                title = "Terminal",
                size = { width = 0.5 },
                filter = toggleterm_direction("vertical"),
            },
        },
        left = {
            {
                ft = "neo-tree",
                title = "Neo-Tree",
                size = { width = 40 },
            },
            { ft = "OverseerList", title = "Overseer", size = { height = 1 / 3 } },
        },
    },
}
