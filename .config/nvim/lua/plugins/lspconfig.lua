return {
    "neovim/nvim-lspconfig",
    lazy = false,
    dependencies = { "saghen/blink.cmp" },
    config = function()
        local lspconfig = require("lspconfig")

        local capabilities = require("blink.cmp").get_lsp_capabilities({
            textDocument = {
                foldingRange = {
                    dynamicRegistration = false,
                    lineFoldingOnly = true,
                },
            },
        })
        vim.lsp.config("*", { capabilities = capabilities })

        vim.lsp.enable("basedpyright")
        vim.lsp.enable("rust_analyzer")

        vim.lsp.config("vtsls", {
            settings = {
                vtsls = {
                    autoUseWorkspaceTsdk = true,
                },
                typescript = {
                    tsdk = "node_modules/typescript/lib",
                },
            },
        })
        vim.lsp.enable("vtsls")

        vim.lsp.config("html", {
            init_options = {
                provideFormatter = false,
                embeddedLanguages = {
                    css = true,
                    javascript = true,
                },
            },
        })
        vim.lsp.enable("html")

        vim.lsp.config("cssls", {
            init_options = {
                provideFormatter = false,
            },
            settings = {
                css = {
                    validate = true,
                    lint = {
                        unknownAtRules = "ignore",
                    },
                },
                scss = {
                    validate = true,
                },
                less = {
                    validate = true,
                },
            },
        })
        vim.lsp.enable("cssls")

        vim.lsp.config("tailwindcss", {
            filetypes = vim.list_extend(vim.deepcopy(vim.lsp.config["tailwindcss"].filetypes), { "tera" }),
            settings = {
                tailwindCSS = {
                    validate = true,
                    includeLanguages = {
                        tera = "html",
                        htmldjango = "html",
                    },
                },
            },
            workspace_required = true,
            root_dir = function(bufnr, on_dir)
                local root = vim.fs.root(bufnr, function(name, path)
                    if name:match("^tailwind%.config%.[cm]?[jt]s$") then
                        return true
                    end

                    if name ~= "package.json" then
                        return false
                    end

                    local ok, pkg = pcall(function()
                        local file = vim.fs.joinpath(path, name)
                        return vim.json.decode(table.concat(vim.fn.readfile(file), "\n"))
                    end)

                    if not ok or type(pkg) ~= "table" then
                        return false
                    end

                    for _, section in ipairs({
                        "dependencies",
                        "devDependencies",
                        "optionalDependencies",
                        "peerDependencies",
                    }) do
                        local deps = pkg[section]
                        if type(deps) == "table" and type(deps.tailwindcss) == "string" then
                            return true
                        end
                    end
                    return false
                end)

                if root then
                    on_dir(root)
                end
            end,
        })
        vim.lsp.enable("tailwindcss")

        vim.lsp.config("emmet_language_server", {
            filetypes = vim.list_extend(vim.deepcopy(vim.lsp.config["emmet_language_server"].filetypes), { "tera" }),
            init_options = {
                includeLanguages = {
                    tera = "html",
                    htmldjango = "html",
                },
                showAbbreviationSuggestions = true,
                showExpandedAbbreviation = "always",
                showSuggestionsAsSnippets = true,
            },
        })
        vim.lsp.enable("emmet_language_server")

        vim.lsp.config("eslint", {
            settings = {
                validate = "on",
                format = false,
                run = "onType",
                workingDirectory = {
                    mode = "auto",
                },
            },
        })
        vim.lsp.enable("eslint")

        vim.lsp.config("jsonls", {
            settings = {
                json = {
                    format = {
                        enable = true,
                    },
                    keepLines = {
                        enable = true,
                    },
                    validate = {
                        enable = true,
                    },
                },
            },
        })
        vim.lsp.enable("jsonls")

        vim.lsp.config("harper_ls", {
            settings = {
                ["harper-ls"] = {
                    userDictPath = "",
                    workspaceDictPath = "",
                    fileDictPath = "",
                    linters = {
                        SpellCheck = true,
                        SpelledNumbers = false,
                        AnA = true,
                        SentenceCapitalization = false,
                        UnclosedQuotes = true,
                        WrongApostrophe = false,
                        LongSentences = true,
                        RepeatedWords = true,
                        Spaces = true,
                        CorrectNumberSuffix = true,
                    },
                    codeActions = {
                        ForceStable = false,
                    },
                    markdown = {
                        IgnoreLinkTitle = false,
                    },
                    diagnosticSeverity = "hint",
                    isolateEnglish = false,
                    dialect = "American",
                    maxFileLength = 120000,
                    ignoredLintsPath = "",
                    excludePatterns = {},
                },
            },
        })
        vim.lsp.enable("harper_ls")

        local clangd_markers = vim.lsp.config["clangd"].root_markers or {}
        vim.lsp.config("clangd", {
            cmd = {
                "clangd",
                "--background-index",
                "--clang-tidy",
                "--completion-style=detailed",
                "--function-arg-placeholders",
                "--header-insertion=iwyu",
                "--pch-storage=memory",
                "-j=8",
            },
            init_options = {
                fallbackFlags = { "-std=c++20" },
            },
            root_markers = {
                ".clang-tidy",
                ".clangd",
                ".clang-format",
                "compile_commands.json",
                "compile_flags.txt",
                "configure.ac",
                "CMakeLists.txt",
                ".git",
            },
        })
        vim.lsp.enable("clangd")

        vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
            desc = "Go to Definition",
            noremap = true,
            silent = true,
        })
        vim.keymap.set(
            "n",
            "<Leader><Space>",
            vim.lsp.buf.code_action,
            { desc = "LSP Code Action", noremap = true, silent = true }
        )
        vim.keymap.set("n", "<Leader>rn", vim.lsp.buf.rename, {
            desc = "Rename symbol",
            noremap = true,
            silent = true,
        })
    end,
}
