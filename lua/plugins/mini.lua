
-- ============================================================================
-- Mini.nvim Configuration - Utility Modules
-- ============================================================================

local status_ok, mini_move = pcall(require, 'mini.move')
if not status_ok then
    return
end

-- Mini.move - Move lines/selections
mini_move.setup({
    mappings = {
        left = '<M-h>',
        right = '<M-l>',
        down = '<M-j>',
        up = '<M-k>',
        line_left = '<M-h>',
        line_right = '<M-l>',
        line_down = '<M-j>',
        line_up = '<M-k>',
    },
})
