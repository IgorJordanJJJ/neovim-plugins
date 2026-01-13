
-- ============================================================================
-- Mason Configuration - LSP Server Installer
-- ============================================================================
-- Automatic installation of language servers, formatters, and linters

local status_ok, mason = pcall(require, "mason")
if not status_ok then
    return
end

mason.setup({
    ui = {
        border = "rounded",
        icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗"
        },
        keymaps = {
            toggle_package_expand = "<CR>",
            install_package = "i",
            update_package = "u",
            check_package_version = "c",
            update_all_packages = "U",
            check_outdated_packages = "C",
            uninstall_package = "X",
            cancel_installation = "<C-c>",
            apply_language_filter = "<C-f>",
        },
    },
    max_concurrent_installers = 10,
})

-- ============================================================================
-- Mason LSPConfig Integration
-- ============================================================================

local lspconfig_ok, mason_lspconfig = pcall(require, "mason-lspconfig")
if not lspconfig_ok then
    return
end

mason_lspconfig.setup({
    -- Automatically install these LSP servers
    ensure_installed = {
        -- Python
        "pyright",
        "ruff",

        -- JavaScript/TypeScript
        "ts_ls",
        "angularls",
        "eslint",

        -- Java/Kotlin
        "jdtls",
        "kotlin_language_server",

        -- Web Development
        "html",
        "cssls",
        "tailwindcss",
        "emmet_ls",
        "jsonls",

        -- Configuration & Data
        "yamlls",
        "taplo",  -- TOML

        -- Markup
        "marksman",  -- Markdown

        -- Shell & Docker
        "bashls",
        "dockerls",
        "docker_compose_language_service",

        -- Lua (for Neovim config)
        "lua_ls",

        -- SQL
        "sqlls",
    },

    -- Automatically install LSP servers when opening supported files
    automatic_installation = true,
})

-- ============================================================================
-- Additional Tools Configuration
-- ============================================================================

-- These are formatters and linters, not LSP servers
-- They will be used by conform.nvim and nvim-lint

local tools_to_install = {
    -- Python
    "black",          -- Python formatter
    "isort",          -- Python import sorter
    "mypy",           -- Python type checker
    "debugpy",        -- Python debugger

    -- JavaScript/TypeScript
    "prettier",       -- JS/TS/HTML/CSS formatter
    "eslint_d",       -- JS/TS linter (faster)

    -- Java
    "google-java-format",  -- Java formatter
    "checkstyle",     -- Java linter

    -- Shell
    "shfmt",          -- Shell formatter
    "shellcheck",     -- Shell linter

    -- Markdown
    "markdownlint",   -- Markdown linter

    -- YAML
    "yamllint",       -- YAML linter
    "yamlfmt",        -- YAML formatter

    -- SQL
    "sqlfluff",       -- SQL linter
    "sql-formatter",  -- SQL formatter
}

-- Auto-install additional tools
vim.api.nvim_create_autocmd("User", {
    pattern = "MasonToolsUpdateCompleted",
    callback = function()
        vim.schedule(function()
            print("Mason tools updated!")
        end)
    end,
})

-- Note: To manually install additional tools, run :Mason and press 'i' on desired package
