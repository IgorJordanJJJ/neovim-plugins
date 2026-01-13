
-- ============================================================================
-- Nvim-Lint Configuration - Code Linting
-- ============================================================================

local status_ok, lint = pcall(require, 'lint')
if not status_ok then
    return
end

lint.linters_by_ft = {
    -- Python
    python = { 'mypy' },

    -- JavaScript/TypeScript
    javascript = { 'eslint_d' },
    typescript = { 'eslint_d' },
    javascriptreact = { 'eslint_d' },
    typescriptreact = { 'eslint_d' },

    -- Java
    java = { 'checkstyle' },

    -- Markdown
    markdown = { 'markdownlint' },

    -- YAML
    yaml = { 'yamllint' },

    -- Shell
    sh = { 'shellcheck' },
    bash = { 'shellcheck' },

    -- SQL
    sql = { 'sqlfluff' },
}

-- Auto-lint on save and text change
vim.api.nvim_create_autocmd({ "BufWritePost", "TextChanged", "InsertLeave" }, {
    callback = function()
        local lint_ok, lint_mod = pcall(require, "lint")
        if lint_ok then
            lint_mod.try_lint()
        end
    end,
})
