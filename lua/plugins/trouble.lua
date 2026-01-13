
-- ============================================================================
-- Trouble Configuration - Diagnostics Panel
-- ============================================================================

local status_ok, trouble = pcall(require, "trouble")
if not status_ok then
    return
end

trouble.setup({
    icons = true,
    fold_open = "",
    fold_closed = "",
    indent_lines = true,
    signs = {
        error = "",
        warning = "",
        hint = "",
        information = "",
        other = "",
    },
    use_diagnostic_signs = true,
})
