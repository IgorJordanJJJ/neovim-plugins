
-- ============================================================================
-- Treesitter Configuration - Advanced Syntax Highlighting
-- ============================================================================

local status_ok, configs = pcall(require, 'nvim-treesitter.configs')
if not status_ok then
    vim.notify("nvim-treesitter not found! Plugins may still be installing...", vim.log.levels.WARN)
    return
end

configs.setup {
    -- Install parsers for all supported languages
    ensure_installed = {
        -- Programming Languages
        "python",
        "java",
        "kotlin",
        "javascript",
        "typescript",
        "tsx",
        "lua",
        "vim",
        "vimdoc",
        "bash",
        "c",
        "cpp",
        "rust",
        "go",

        -- Web Development
        "html",
        "css",
        "scss",
        "json",
        "json5",
        "jsonc",

        -- Configuration & Data
        "yaml",
        "toml",
        "xml",

        -- Markup & Documentation
        "markdown",
        "markdown_inline",
        "rst",

        -- Build & Config Files
        "dockerfile",
        "make",
        "cmake",
        "ninja",

        -- Version Control
        "git_config",
        "git_rebase",
        "gitattributes",
        "gitcommit",
        "gitignore",

        -- Database
        "sql",

        -- Other
        "regex",
        "comment",
    },

    -- Install parsers synchronously (only applied to `ensure_installed`)
    sync_install = false,

    -- Automatically install missing parsers when entering buffer
    auto_install = true,

    -- List of parsers to ignore installing
    ignore_install = {},

    -- ========================================================================
    -- Highlighting
    -- ========================================================================
    highlight = {
        enable = true,

        -- Disable for large files
        disable = function(lang, buf)
            local max_filesize = 100 * 1024 -- 100 KB
            local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
            if ok and stats and stats.size > max_filesize then
                return true
            end
        end,

        -- Additional vim regex highlighting
        additional_vim_regex_highlighting = false,
    },

    -- ========================================================================
    -- Indentation
    -- ========================================================================
    indent = {
        enable = true,
        -- Disable for specific languages if needed
        disable = {},
    },

    -- ========================================================================
    -- Incremental Selection
    -- ========================================================================
    incremental_selection = {
        enable = true,
        keymaps = {
            init_selection = "<CR>",
            node_incremental = "<CR>",
            scope_incremental = "<S-CR>",
            node_decremental = "<BS>",
        },
    },

    -- ========================================================================
    -- Context (show function/class context)
    -- ========================================================================
    context_commentstring = {
        enable = true,
        enable_autocmd = false,
    },
}

-- ============================================================================
-- Folding with Treesitter
-- ============================================================================

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "nvim_treesitter#foldexpr()"
vim.opt.foldenable = false  -- Don't fold by default
