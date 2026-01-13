
-- ============================================================================
-- Autopairs Configuration - Auto Close Brackets
-- ============================================================================

local status_ok, autopairs = pcall(require, 'nvim-autopairs')
if not status_ok then
    return
end

autopairs.setup({
    check_ts = true,
    ts_config = {
        lua = {'string'},
        javascript = {'template_string'},
        java = false,
    },
    disable_filetype = { "TelescopePrompt", "vim" },
    fast_wrap = {
        map = '<M-e>',
        chars = { '{', '[', '(', '"', "'" },
        pattern = [=[[%'%"%>%]%)%}%,]]=],
        end_key = '$',
        keys = 'qwertyuiopzxcvbnmasdfghjkl',
        check_comma = true,
        highlight = 'Search',
        highlight_grey='Comment'
    },
})

-- Integration with nvim-cmp
local cmp_autopairs_ok, cmp_autopairs = pcall(require, 'nvim-autopairs.completion.cmp')
local cmp_ok, cmp = pcall(require, 'cmp')

if cmp_autopairs_ok and cmp_ok then
    cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())
end
