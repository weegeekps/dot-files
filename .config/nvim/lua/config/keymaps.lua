local keymap = vim.keymap.set

-- Leader key
vim.g.mapleader = "\\"
vim.g.maplocalleader = "\\"

-- Cursor navigation
keymap("n", "<Home>", "^", { noremap = true, silent = true })
keymap("i", "<Home>", "<C-o>^", { noremap = true, silent = true })

-- Quit All
keymap("n", "<Leader>qq", ":qa<CR>", { desc = "Quit All without Saving", noremap = true, silent = true })

-- Quit All & Save
keymap("n", "<Leader>qs", ":wqa<CR>", { desc = "Quit All and Save", noremap = true, silent = true })

-- Save All
keymap("n", "<Leader>s", ":wa<CR>", { desc = "Save All", noremap = true, silent = true })

-- Linting
keymap("n", "<Leader>\\", ":lua require('lint').try_lint()<CR>", { desc = "Do Lint", noremap = true, silent = true })

-- Buffer navigation
keymap("n", "<Leader>n", ":bn<CR>", { desc = "Next Buffer", noremap = true, silent = true })
keymap("n", "<Leader>p", ":bp<CR>", { desc = "Previous Buffer", noremap = true, silent = true })
keymap("n", "<C-Tab>", ":b#<CR>", { desc = "Last Buffer", noremap = true, silent = true })

-- Surround
-- Insert mode Ctrl-U
keymap("i", "<C-U>", "<C-G>u<C-U>", { desc = "Surround", noremap = true })

-- Format shortcut for Rust (rustfmt)
keymap("n", "ff", function()
    require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Force rustfmt", noremap = true, silent = true })

-- C++ toggle between Header and Source file
keymap(
    "n",
    "<Leader>dh",
    ":LspClangdSwitchSourceHeader<CR>",
    { desc = "Switch to Header/Source file", noremap = true, silent = true }
)

-- Neovide Specific
if vim.g.neovide then
    -- System Copy, Cut, Paste
    keymap({ "n", "v" }, "<Leader>x", '"+d', { desc = "Cut to system register", noremap = true })
    keymap({ "n", "v" }, "<Leader>c", '"+y', { desc = "Copy to system register", noremap = true })
    keymap({ "n", "v" }, "<Leader>p", '"+p', { desc = "Paste from system register", noremap = true })

    -- Zoom In
    keymap("n", "<C-=>", function()
        vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1
    end, { desc = "Zoom In", noremap = true, silent = true })

    -- Zoom Reset
    keymap("n", "<C-->", function()
        -- On Windows I use a 0.8 scaling factor.
        -- See options.lua
        vim.g.neovide_scale_factor = vim.fn.has("win64") == 1 and 0.8 or 1.0
    end, { desc = "Reset Zoom", noremap = true, silent = true })
end
