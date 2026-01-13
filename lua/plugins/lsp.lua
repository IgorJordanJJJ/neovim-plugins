
-- ============================================================================
-- LSP Configuration for All Supported Languages
-- ============================================================================
-- Java, Kotlin, Python, JavaScript, TypeScript, React, Angular, and more

local status_ok, lspconfig = pcall(require, 'lspconfig')
if not status_ok then
    vim.notify("lspconfig not found!", vim.log.levels.ERROR)
    return
end

-- ============================================================================
-- Diagnostic Configuration
-- ============================================================================

vim.diagnostic.config({
    virtual_text = {
        prefix = '●',
        source = "if_many",
    },
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    float = {
        border = 'rounded',
        source = 'always',
        header = '',
        prefix = '',
    },
})

-- Diagnostic signs
local signs = {
    { name = "DiagnosticSignError", text = "" },
    { name = "DiagnosticSignWarn", text = "" },
    { name = "DiagnosticSignHint", text = "" },
    { name = "DiagnosticSignInfo", text = "" },
}

for _, sign in ipairs(signs) do
    vim.fn.sign_define(sign.name, { texthl = sign.name, text = sign.text, numhl = "" })
end

-- ============================================================================
-- Global LSP Keybindings
-- ============================================================================

vim.keymap.set('n', '<space>e', vim.diagnostic.open_float, {desc = "Show diagnostic"})
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, {desc = "Previous diagnostic"})
vim.keymap.set('n', ']d', vim.diagnostic.goto_next, {desc = "Next diagnostic"})
vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist, {desc = "Diagnostic list"})

-- ============================================================================
-- LSP Attach Configuration
-- ============================================================================

-- Common on_attach function for all LSP servers
local on_attach = function(client, bufnr)
    -- Enable completion triggered by <c-x><c-o>
    vim.api.nvim_buf_set_option(bufnr, 'omnifunc', 'v:lua.vim.lsp.omnifunc')

    -- Buffer local mappings
    local opts = { buffer = bufnr, noremap = true, silent = true }

    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, vim.tbl_extend('force', opts, {desc = "Go to declaration"}))
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, vim.tbl_extend('force', opts, {desc = "Go to definition"}))
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, vim.tbl_extend('force', opts, {desc = "Hover documentation"}))
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, vim.tbl_extend('force', opts, {desc = "Go to implementation"}))
    vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, vim.tbl_extend('force', opts, {desc = "Signature help"}))
    vim.keymap.set('n', '<space>D', vim.lsp.buf.type_definition, vim.tbl_extend('force', opts, {desc = "Type definition"}))
    vim.keymap.set('n', '<space>rn', vim.lsp.buf.rename, vim.tbl_extend('force', opts, {desc = "Rename"}))
    vim.keymap.set({ 'n', 'v' }, '<space>ca', vim.lsp.buf.code_action, vim.tbl_extend('force', opts, {desc = "Code action"}))
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, vim.tbl_extend('force', opts, {desc = "References"}))
    vim.keymap.set('n', '<space>f', function()
        vim.lsp.buf.format { async = true }
    end, vim.tbl_extend('force', opts, {desc = "Format"}))

    -- Highlight symbol under cursor
    if client.server_capabilities.documentHighlightProvider then
        vim.api.nvim_create_augroup("lsp_document_highlight", { clear = true })
        vim.api.nvim_create_autocmd("CursorHold", {
            group = "lsp_document_highlight",
            buffer = bufnr,
            callback = vim.lsp.buf.document_highlight,
        })
        vim.api.nvim_create_autocmd("CursorMoved", {
            group = "lsp_document_highlight",
            buffer = bufnr,
            callback = vim.lsp.buf.clear_references,
        })
    end
end

-- ============================================================================
-- Capabilities Configuration
-- ============================================================================

local capabilities = require('cmp_nvim_lsp').default_capabilities()

-- ============================================================================
-- Language Server Configurations
-- ============================================================================

-- Python (Pyright + Ruff)
-- -----------------------
lspconfig.pyright.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    settings = {
        pyright = {
            disableOrganizeImports = true,
        },
        python = {
            analysis = {
                typeCheckingMode = "basic",
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "workspace",
            },
        },
    },
}

-- Ruff (Python linter & formatter)
lspconfig.ruff.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    init_options = {
        settings = {
            args = {
                "--select=E,F,UP,N,I,ASYNC,S,PTH,B",
                "--line-length=100",
                "--respect-gitignore",
                "--target-version=py311"
            },
        }
    }
}

-- JavaScript & TypeScript
-- ------------------------
lspconfig.ts_ls.setup {
    on_attach = function(client, bufnr)
        -- Disable TypeScript LSP formatting (use prettier instead)
        client.server_capabilities.documentFormattingProvider = false
        client.server_capabilities.documentRangeFormattingProvider = false
        on_attach(client, bufnr)
    end,
    capabilities = capabilities,
    settings = {
        typescript = {
            inlayHints = {
                includeInlayParameterNameHints = 'all',
                includeInlayParameterNameHintsWhenArgumentMatchesName = false,
                includeInlayFunctionParameterTypeHints = true,
                includeInlayVariableTypeHints = true,
                includeInlayPropertyDeclarationTypeHints = true,
                includeInlayFunctionLikeReturnTypeHints = true,
                includeInlayEnumMemberValueHints = true,
            }
        },
        javascript = {
            inlayHints = {
                includeInlayParameterNameHints = 'all',
                includeInlayParameterNameHintsWhenArgumentMatchesName = false,
                includeInlayFunctionParameterTypeHints = true,
                includeInlayVariableTypeHints = true,
                includeInlayPropertyDeclarationTypeHints = true,
                includeInlayFunctionLikeReturnTypeHints = true,
                includeInlayEnumMemberValueHints = true,
            }
        }
    },
    filetypes = {
        "javascript",
        "javascriptreact",
        "javascript.jsx",
        "typescript",
        "typescriptreact",
        "typescript.tsx"
    },
}

-- Angular Language Server
-- -----------------------
lspconfig.angularls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    filetypes = { "typescript", "html", "typescriptreact", "typescript.tsx" }
}

-- Java (jdtls)
-- ------------
-- Note: For better Java support, use nvim-jdtls plugin with separate config
-- This is a basic setup, advanced config should be in ftplugin/java.lua
lspconfig.jdtls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    cmd = { 'jdtls' },
    root_dir = function(fname)
        return lspconfig.util.root_pattern('pom.xml', 'gradle.build', '.git')(fname) or vim.fn.getcwd()
    end,
}

-- Kotlin
-- ------
lspconfig.kotlin_language_server.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    root_dir = lspconfig.util.root_pattern("settings.gradle", "settings.gradle.kts", ".git"),
}

-- HTML
-- ----
lspconfig.html.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    filetypes = { "html", "htmldjango" },
}

-- CSS
-- ---
lspconfig.cssls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    settings = {
        css = {
            validate = true,
            lint = {
                unknownAtRules = "ignore"
            }
        },
        scss = {
            validate = true,
            lint = {
                unknownAtRules = "ignore"
            }
        },
        less = {
            validate = true,
            lint = {
                unknownAtRules = "ignore"
            }
        },
    },
}

-- Tailwind CSS
-- ------------
lspconfig.tailwindcss.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    filetypes = {
        "html",
        "css",
        "scss",
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
    },
}

-- Emmet (HTML/CSS snippets)
-- -------------------------
lspconfig.emmet_ls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    filetypes = {
        "html",
        "htmldjango",
        "css",
        "scss",
        "javascriptreact",
        "typescriptreact",
    },
}

-- JSON
-- ----
lspconfig.jsonls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    settings = {
        json = {
            schemas = require('schemastore').json.schemas(),
            validate = { enable = true },
        },
    },
}

-- YAML
-- ----
lspconfig.yamlls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    settings = {
        yaml = {
            schemas = {
                ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
                ["https://raw.githubusercontent.com/compose-spec/compose-spec/master/schema/compose-spec.json"] = "docker-compose*.yml",
            },
        },
    },
}

-- Lua (for Neovim config development)
-- ------------------------------------
lspconfig.lua_ls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
    settings = {
        Lua = {
            runtime = {
                version = 'LuaJIT',
            },
            diagnostics = {
                globals = { 'vim' },
            },
            workspace = {
                library = vim.api.nvim_get_runtime_file("", true),
                checkThirdParty = false,
            },
            telemetry = {
                enable = false,
            },
        },
    },
}

-- Bash
-- ----
lspconfig.bashls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
}

-- Docker
-- ------
lspconfig.dockerls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
}

-- SQL
-- ---
lspconfig.sqlls.setup {
    on_attach = on_attach,
    capabilities = capabilities,
}

-- Markdown
-- --------
lspconfig.marksman.setup {
    on_attach = on_attach,
    capabilities = capabilities,
}

-- ============================================================================
-- Null-ls alternative handlers (if needed)
-- ============================================================================

-- For additional formatting/linting, configure conform.nvim and nvim-lint
-- See plugins/formatting.lua and plugins/linting.lua
