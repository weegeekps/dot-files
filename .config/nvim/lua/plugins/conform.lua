return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
        {
            "<Leader>l",
            function()
                require("conform").format({ async = true })
            end,
            desc = "Format buffer",
        },
    },
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                rust = { "rustfmt" },
                python = { "black" },
                cpp = { "clang_format" },
                c = { "clang_format" },
                typescript = { "prettier" },
                javascript = { "prettier" },
                html = { "djlint", "prettier", stop_after_first = true },
                htmldjango = { "djlint" },
                tera = { "djlint" },
                css = { "prettier" },
                json = { "prettier", lsp_format = "fallback" },
                lua = { "stylua" },
                d2 = { "d2" },
            },
            formatters = {
                djlint = {
                    command = require("conform.util").from_node_modules("djlint"),
                    require_cwd = true,
                    cwd = require("conform.util").root_file({
                        "djlint.toml",
                        ".djlint.toml",
                        ".djlintrc",
                    }),
                },
                clang_format = {
                    command = "clang-format-18",
                    prepend_args = { "--style=file", "--fallback-style=LLVM" },
                },
                prettier = {
                    require_cwd = true,
                    cwd = require("conform.util").root_file({
                        ".prettierrc",
                        ".prettierrc.json",
                        ".prettierrc.yml",
                        ".prettierrc.yaml",
                        ".prettierrc.json5",
                        ".prettierrc.js",
                        ".prettierrc.cjs",
                        ".prettierrc.mjs",
                        ".prettierrc.toml",
                        "prettier.config.js",
                        "prettier.config.cjs",
                        "prettier.config.mjs",
                    }),
                },
            },
            format_on_save = function(bufnr)
                local external_only =
                    vim.tbl_contains({ "html", "css", "javascript", "typescript" }, vim.bo[bufnr].filetype)
                return {
                    timeout_ms = 500,
                    lsp_format = external_only and "never" or "fallback",
                }
            end,
        })
    end,
}
