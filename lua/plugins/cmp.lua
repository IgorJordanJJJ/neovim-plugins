
-- ============================================================================
-- Autocompletion Configuration (nvim-cmp)
-- ============================================================================

local status_ok, cmp = pcall(require, 'cmp')
if not status_ok then
    vim.notify("nvim-cmp not found! Plugins may still be installing...", vim.log.levels.WARN)
    return
end

local luasnip_ok, luasnip = pcall(require, 'luasnip')
if not luasnip_ok then
    vim.notify("luasnip not found! Plugins may still be installing...", vim.log.levels.WARN)
    return
end

-- Load friendly-snippets
require("luasnip.loaders.from_vscode").lazy_load()

-- ============================================================================
-- Icons for Completion Menu
-- ============================================================================

local kind_icons = {
    Text = "",
    Method = "󰆧",
    Function = "󰊕",
    Constructor = "",
    Field = "󰇽",
    Variable = "󰂡",
    Class = "󰠱",
    Interface = "",
    Module = "",
    Property = "󰜢",
    Unit = "",
    Value = "󰎠",
    Enum = "",
    Keyword = "󰌋",
    Snippet = "",
    Color = "󰏘",
    File = "󰈙",
    Reference = "",
    Folder = "󰉋",
    EnumMember = "",
    Constant = "󰏿",
    Struct = "",
    Event = "",
    Operator = "󰆕",
    TypeParameter = "󰅲",
}

-- ============================================================================
-- CMP Setup
-- ============================================================================

cmp.setup({
    -- Snippet engine
    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end,
    },

    -- Window appearance
    window = {
        completion = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered(),
    },

    -- Key mappings
    mapping = cmp.mapping.preset.insert({
        ['<C-b>'] = cmp.mapping.scroll_docs(-4),
        ['<C-f>'] = cmp.mapping.scroll_docs(4),
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<C-e>'] = cmp.mapping.abort(),
        ['<CR>'] = cmp.mapping.confirm({ select = false }),

        -- Tab completion
        ['<Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
                luasnip.expand_or_jump()
            else
                fallback()
            end
        end, { 'i', 's' }),

        -- Shift-Tab for previous
        ['<S-Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
                luasnip.jump(-1)
            else
                fallback()
            end
        end, { 'i', 's' }),
    }),

    -- Formatting
    formatting = {
        fields = { "kind", "abbr", "menu" },
        format = function(entry, vim_item)
            -- Kind icons
            vim_item.kind = string.format('%s %s', kind_icons[vim_item.kind], vim_item.kind)

            -- Source
            vim_item.menu = ({
                nvim_lsp = "[LSP]",
                luasnip = "[Snippet]",
                buffer = "[Buffer]",
                path = "[Path]",
                nvim_lua = "[Lua]",
            })[entry.source.name]

            return vim_item
        end,
    },

    -- Completion sources (order matters)
    sources = cmp.config.sources({
        { name = 'nvim_lsp', priority = 1000 },
        { name = 'luasnip', priority = 750 },
        { name = 'nvim_lsp_signature_help', priority = 700 },
        { name = 'buffer', priority = 500, keyword_length = 3 },
        { name = 'path', priority = 250 },
    }),

    -- Experimental features
    experimental = {
        ghost_text = true,
    },

    -- Performance
    performance = {
        debounce = 60,
        throttle = 30,
        fetching_timeout = 500,
    },
})

-- ============================================================================
-- Filetype-specific configurations
-- ============================================================================

-- Git commits
cmp.setup.filetype('gitcommit', {
    sources = cmp.config.sources({
        { name = 'buffer' },
    })
})

-- Command line: search
cmp.setup.cmdline({ '/', '?' }, {
    mapping = cmp.mapping.preset.cmdline(),
    sources = {
        { name = 'buffer' }
    }
})

-- Command line: commands
cmp.setup.cmdline(':', {
    mapping = cmp.mapping.preset.cmdline(),
    sources = cmp.config.sources({
        { name = 'path' }
    }, {
        { name = 'cmdline', keyword_length = 2 }
    })
})

-- ============================================================================
-- LuaSnip Configuration
-- ============================================================================

luasnip.config.set_config({
    history = true,
    updateevents = "TextChanged,TextChangedI",
    enable_autosnippets = true,
})

-- Custom snippets
-- Add your own snippets here or in separate files

-- Example: Python snippet
luasnip.add_snippets("python", {
    luasnip.snippet("main", {
        luasnip.text_node({
            'if __name__ == "__main__":',
            '    '
        }),
        luasnip.insert_node(1, "main()"),
    }),
})

-- Example: Java snippet
luasnip.add_snippets("java", {
    luasnip.snippet("psvm", {
        luasnip.text_node({
            'public static void main(String[] args) {',
            '    '
        }),
        luasnip.insert_node(1),
        luasnip.text_node({
            '',
            '}'
        }),
    }),
})

-- Example: TypeScript React Component
luasnip.add_snippets("typescriptreact", {
    luasnip.snippet("rfc", {
        luasnip.text_node('import React from "react";'),
        luasnip.text_node({'', '', 'interface '}),
        luasnip.insert_node(1, "ComponentName"),
        luasnip.text_node({'Props {', '    '}),
        luasnip.insert_node(2),
        luasnip.text_node({'', '}', '', 'const '}),
        luasnip.dynamic_node(3, function(args) return luasnip.snippet_node(nil, {luasnip.text_node(args[1][1])}) end, {1}),
        luasnip.text_node(': React.FC<'),
        luasnip.dynamic_node(4, function(args) return luasnip.snippet_node(nil, {luasnip.text_node(args[1][1])}) end, {1}),
        luasnip.text_node({'Props> = (props) => {', '    return (', '        <div>'}),
        luasnip.insert_node(5),
        luasnip.text_node({'</div>', '    );', '};', '', 'export default '}),
        luasnip.dynamic_node(6, function(args) return luasnip.snippet_node(nil, {luasnip.text_node(args[1][1])}) end, {1}),
        luasnip.text_node(';'),
    }),
})
