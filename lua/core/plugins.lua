
-- ============================================================================
-- Plugin Manager Setup (Lazy.nvim)
-- ============================================================================
-- Comprehensive plugin configuration for multi-language development

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

    -- ========================================================================
    -- Core LSP & Completion
    -- ========================================================================

    -- LSP Configuration
    { 'neovim/nvim-lspconfig' },
    { 'williamboman/mason.nvim' },
    { 'williamboman/mason-lspconfig.nvim' },

    -- Autocomplete
    { 'hrsh7th/nvim-cmp' },
    { 'hrsh7th/cmp-nvim-lsp' },
    { 'hrsh7th/cmp-buffer' },
    { 'hrsh7th/cmp-path' },
    { 'hrsh7th/cmp-cmdline' },
    { 'hrsh7th/cmp-nvim-lsp-signature-help' },

    -- Snippets
    { 'L3MON4D3/LuaSnip' },
    { 'saadparwaiz1/cmp_luasnip' },
    { 'rafamadriz/friendly-snippets' },

    -- ========================================================================
    -- Syntax & Code Intelligence
    -- ========================================================================

    -- Treesitter for syntax highlighting
    {
        'nvim-treesitter/nvim-treesitter',
        build = ':TSUpdate',
    },

    -- ========================================================================
    -- Navigation & File Management
    -- ========================================================================

    -- File explorer
    {
        "nvim-tree/nvim-tree.lua",
        version = "*",
        lazy = false,
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
    },

    -- Fuzzy finder
    {
        'nvim-telescope/telescope.nvim',
        tag = '0.1.6',
        dependencies = { 'nvim-lua/plenary.nvim' }
    },

    -- ========================================================================
    -- UI Enhancements
    -- ========================================================================

    -- Status line
    {
        'nvim-lualine/lualine.nvim',
        dependencies = { 'nvim-tree/nvim-web-devicons' }
    },

    -- Buffer line
    {
        'akinsho/bufferline.nvim',
        version = "*",
        dependencies = 'nvim-tree/nvim-web-devicons'
    },

    -- Dashboard
    {
        'nvimdev/dashboard-nvim',
        event = 'VimEnter',
        dependencies = { 'nvim-tree/nvim-web-devicons' }
    },

    -- Indent guides
    { 'lukas-reineke/indent-blankline.nvim', main = "ibl" },

    -- Color highlighter (modern alternative)
    { 'NvChad/nvim-colorizer.lua' },

    -- Smooth scrolling
    { 'karb94/neoscroll.nvim' },

    -- Better UI for messages, cmdline and popups
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        dependencies = {
            "MunifTanjim/nui.nvim",
            "rcarriga/nvim-notify",
        }
    },

    -- ========================================================================
    -- Code Quality & Diagnostics
    -- ========================================================================

    -- Diagnostics panel
    {
        "folke/trouble.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },

    -- TODO comments
    {
        "folke/todo-comments.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
    },

    -- Linting
    { 'mfussenegger/nvim-lint' },

    -- Formatting
    { 'stevearc/conform.nvim' },

    -- Schema store for JSON/YAML
    { 'b0o/schemastore.nvim' },

    -- ========================================================================
    -- Git Integration
    -- ========================================================================

    -- Git signs
    { 'lewis6991/gitsigns.nvim' },

    -- Git integration in telescope
    { 'nvim-telescope/telescope-github.nvim' },

    -- ========================================================================
    -- Editing Enhancements
    -- ========================================================================

    -- Auto pairs
    { 'windwp/nvim-autopairs' },

    -- Comments
    { 'numToStr/Comment.nvim' },

    -- Surround
    { 'kylechui/nvim-surround', version = "*" },

    -- Multiple cursors
    { 'mg979/vim-visual-multi' },

    -- Better escape
    { "max397574/better-escape.nvim" },

    -- Mini utilities
    { 'echasnovski/mini.nvim', version = false },

    -- ========================================================================
    -- Terminal
    -- ========================================================================

    -- Toggle terminal
    { 'akinsho/toggleterm.nvim', version = "*" },

    -- ========================================================================
    -- Java/Kotlin Specific
    -- ========================================================================

    -- Java development
    { 'mfussenegger/nvim-jdtls' },

    -- ========================================================================
    -- JavaScript/TypeScript/React/Angular Specific
    -- ========================================================================


    -- Package info for package.json
    {
        'vuki656/package-info.nvim',
        dependencies = { 'MunifTanjim/nui.nvim' },
    },

    -- ========================================================================
    -- Color Schemes
    -- ========================================================================

    { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
    { "folke/tokyonight.nvim", priority = 1000 },
    { "ellisonleao/gruvbox.nvim", priority = 1000 },
    { "navarasu/onedark.nvim", priority = 1000 },
    { "EdenEast/nightfox.nvim", priority = 1000 },
    { "rebelot/kanagawa.nvim", priority = 1000 },

    -- ========================================================================
    -- Utilities
    -- ========================================================================

    -- Which-key (keyboard shortcuts helper)
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
    },

    -- Highlight word under cursor
    { 'RRethy/vim-illuminate' },

    -- Session management
    { 'rmagatti/auto-session' },

    -- Cellular automaton (fun animation)
    { 'Eandrju/cellular-automaton.nvim' },

})
