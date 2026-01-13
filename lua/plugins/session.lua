
-- ============================================================================
-- Auto-Session Configuration - Session Management
-- ============================================================================

local status_ok, auto_session = pcall(require, 'auto-session')
if not status_ok then
    return
end

auto_session.setup({
    enabled = true,
    auto_save = true,
    auto_restore = true,
    suppressed_dirs = { '~/', '~/Projects', '~/Downloads', '/' },
    log_level = 'error',
})

-- Add localoptions to sessionoptions
vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"
