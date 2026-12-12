vim.lsp.config("basedpyright", {
    settings = {
        basedpyright = {
            analysis = {
                -- autoSearchPaths = true,
                -- useLibraryCodeForTypes = true,
                -- autoImportCompletions = true,
                -- logLevel = "Warning",
                -- diagnosticMode = "openFilesOnly",
                typeCheckingMode = "basic",
            },
        },
    },
})

vim.lsp.config("lua_ls", {
    settings = {
        Lua = {
            diagnostics = {
                globals = {
                    "vim",
                    "hs",
                },
            },
            workspace = {
                library = {
                    [vim.fn.expand "$VIMRUNTIME/lua"] = true,
                    [vim.fn.expand "$VIMRUNTIME/lua/vim/lsp"] = true,
                    [vim.fn.stdpath "data" .. "/lazy/lazy.nvim/lua/lazy"] = true,
                },
                maxPreload = 100000,
                preloadFileSize = 10000,
            },
            format = {
                enable = false,
            },
        },
    },
})

vim.lsp.config("ts_ls", {
    filetypes = {
        "javascript",
        "javascriptreact",
        "javascript.jsx",
        "typescript",
        "typescriptreact",
        "typescript.tsx",
        "astro",
    },
})

vim.lsp.config("gopls", {
    settings = {
        gopls = {
            completeUnimported = true,
            usePlaceholders = true,
            analyses = {
                unusedparams = true,
            },
        },
    },
})

vim.lsp.config("yamlls", {
    -- Compose has its own language server, including its schema.
    filetypes = { "yaml", "yaml.gitlab", "yaml.helm-values" },
    settings = {
        yaml = {
            schemaStore = {
                enable = true,
                url = "https://www.schemastore.org/api/json/catalog.json",
            },
            validate = true,
            schemas = {
                -- Other manifests can opt in with a yaml-language-server schema modeline.
                kubernetes = "*.k8s.{yaml,yml}",
                ["https://raw.githubusercontent.com/datreeio/CRDs-catalog/refs/heads/main/external-secrets.io/externalsecret_v1.json"] = "external-secret.{yml,yaml}",
                ["https://raw.githubusercontent.com/datreeio/CRDs-catalog/refs/heads/main/karpenter.sh/nodepool_v1.json"] = "nodepool.{yml,yaml}",
            },
        },
    },
})
