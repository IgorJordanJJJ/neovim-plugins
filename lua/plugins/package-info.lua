
-- ============================================================================
-- Package Info Configuration - package.json utilities
-- ============================================================================

local status_ok, package_info = pcall(require, 'package-info')
if not status_ok then
    return
end

package_info.setup({
    colors = {
        up_to_date = "#3C4048",
        outdated = "#d19a66",
    },
    icons = {
        enable = true,
        style = {
            up_to_date = "|  ",
            outdated = "|  ",
        },
    },
    autostart = true,
    hide_up_to_date = false,
    hide_unstable_versions = false,
})

-- Keymaps
vim.keymap.set('n', '<leader>ns', package_info.show, {desc = "Show package versions"})
vim.keymap.set('n', '<leader>nc', package_info.hide, {desc = "Hide package versions"})
vim.keymap.set('n', '<leader>nt', package_info.toggle, {desc = "Toggle package versions"})
vim.keymap.set('n', '<leader>nu', package_info.update, {desc = "Update package"})
vim.keymap.set('n', '<leader>nd', package_info.delete, {desc = "Delete package"})
vim.keymap.set('n', '<leader>ni', package_info.install, {desc = "Install package"})
vim.keymap.set('n', '<leader>np', package_info.change_version, {desc = "Change package version"})
