
-- ============================================================================
-- DevMaster.nvim - Professional Multi-Language Development Environment
-- ============================================================================
-- Optimized for: Java, Kotlin, Spring Boot, JavaScript, TypeScript,
--                React, Angular, Python, and more
-- Author: Professional Developer
-- License: MIT
-- ============================================================================

-- Performance optimization
vim.loader.enable()

-- ============================================================================
-- Core Configuration
-- ============================================================================

require('core.configs')   -- Basic Neovim settings
require('core.plugins')   -- Plugin definitions with Lazy.nvim
require('core.mappings')  -- Keyboard shortcuts
require('core.colors')    -- Color scheme configuration

-- ============================================================================
-- Plugin Configurations
-- ============================================================================

-- LSP & Language Support
require('plugins.lsp')           -- LSP configuration for all languages
require('plugins.mason')         -- LSP server installer
require('plugins.cmp')           -- Autocompletion
require('plugins.treesitter')    -- Syntax highlighting

-- Navigation & File Management
require('plugins.nvim-tree')     -- File explorer
require('plugins.telescope')     -- Fuzzy finder

-- UI Enhancements
require('plugins.lualine')       -- Status line
require('plugins.bufferline')    -- Buffer tabs
require('plugins.dashboard')     -- Start screen
require('plugins.colorizer')     -- Color highlighter
require('plugins.indent')        -- Indent guides
require('plugins.neoscroll')     -- Smooth scrolling

-- Code Quality
require('plugins.trouble')       -- Diagnostics panel
require('plugins.todo')          -- TODO comments
require('plugins.formatting')    -- Code formatting
require('plugins.linting')       -- Code linting

-- Git Integration
require('plugins.gitsigns')      -- Git decorations

-- Editing Enhancements
require('plugins.autopairs')     -- Auto close pairs
require('plugins.comment')       -- Easy comments
require('plugins.surround')      -- Surround text objects
require('plugins.mini')          -- Mini utilities

-- Terminal
require('plugins.toggleterm')    -- Floating terminal

-- Utilities
require('plugins.whichkey')      -- Keyboard shortcuts helper
require('plugins.session')       -- Session management
require('plugins.cellular')      -- Fun animations
require('plugins.noice')         -- Better UI

-- Language-Specific
require('plugins.package-info')  -- Package.json info

-- ============================================================================
-- Welcome Message
-- ============================================================================

vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        if vim.fn.argc() == 0 and vim.fn.line2byte("$") == -1 then
            vim.defer_fn(function()
                print("DevMaster.nvim loaded successfully!")
            end, 100)
        end
    end,
})
