
-- ============================================================================
-- Indent Blankline Configuration - Indent Guides
-- ============================================================================

local status_ok, ibl = pcall(require, "ibl")
if not status_ok then
    return
end

ibl.setup({
    indent = {
        char = "│",
        tab_char = "│",
    },
    scope = {
        enabled = true,
        show_start = true,
        show_end = false,
    },
    exclude = {
        filetypes = {
            "help",
            "dashboard",
            "NvimTree",
            "Trouble",
            "lazy",
            "mason",
            "notify",
            "toggleterm",
            "lazyterm",
        },
    },
})
