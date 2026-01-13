
-- ============================================================================
-- Which-Key Configuration - Keyboard Shortcuts Helper
-- ============================================================================

local status_ok, which_key = pcall(require, "which-key")
if not status_ok then
    return
end

which_key.setup({
    preset = "modern",
    delay = 300,
})

-- Register key mappings with descriptions
which_key.add({
    { "<leader>f", group = "Find" },
    { "<leader>ff", desc = "Find files" },
    { "<leader>fg", desc = "Live grep" },
    { "<leader>fb", desc = "Find buffers" },
    { "<leader>fh", desc = "Help tags" },
    { "<leader>fr", desc = "Recent files" },

    { "<leader>b", group = "Buffer" },
    { "<leader>bc", desc = "Close other buffers" },

    { "<leader>x", group = "Diagnostics" },
    { "<leader>xx", desc = "Toggle diagnostics" },
    { "<leader>xd", desc = "Document diagnostics" },

    { "<leader>t", desc = "Toggle terminal" },
    { "<leader>th", desc = "Terminal horizontal" },
    { "<leader>tv", desc = "Terminal vertical" },
    { "<leader>td", desc = "Todo list" },
    { "<leader>tf", desc = "Tree focus" },

    { "<leader>e", desc = "Toggle file explorer" },
    { "<leader>m", desc = "Open Mason" },
    { "<leader>g", group = "Git" },
    { "<leader>gg", desc = "LazyGit" },

    { "<leader>c", group = "Code" },
    { "<leader>ca", desc = "Code actions" },
    { "<leader>rn", desc = "Rename" },
    { "<leader>fm", desc = "Format" },
})
