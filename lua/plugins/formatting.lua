
-- ============================================================================
-- Conform.nvim Configuration - Code Formatting
-- ============================================================================

local status_ok, conform = pcall(require, "conform")
if not status_ok then
    return
end

conform.setup({
    formatters_by_ft = {
        -- Python
        python = { "isort", "black" },

        -- JavaScript/TypeScript
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },

        -- Java
        java = { "google-java-format" },

        -- Web
        html = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
        json = { "prettier" },
        jsonc = { "prettier" },
        yaml = { "yamlfmt" },

        -- Markdown
        markdown = { "prettier" },

        -- Shell
        sh = { "shfmt" },
        bash = { "shfmt" },

        -- SQL
        sql = { "sql-formatter" },

        -- Lua
        lua = { "stylua" },
    },

    format_on_save = {
        timeout_ms = 500,
        lsp_fallback = true,
    },

    formatters = {
        black = {
            prepend_args = { "--line-length", "100" },
        },
        prettier = {
            prepend_args = { "--tab-width", "2" },
        },
        shfmt = {
            prepend_args = { "-i", "2" },
        },
    },
})

-- Manual format command
vim.api.nvim_create_user_command("Format", function(args)
    local conform_ok, conform_mod = pcall(require, "conform")
    if not conform_ok then
        vim.notify("Conform not available", vim.log.levels.ERROR)
        return
    end

    local range = nil
    if args.count ~= -1 then
        local end_line = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
        range = {
            start = { args.line1, 0 },
            ["end"] = { args.line2, end_line:len() },
        }
    end
    conform_mod.format({ async = true, lsp_fallback = true, range = range })
end, { range = true })
