
-- ============================================================================
-- Keyboard Mappings
-- ============================================================================
-- Optimized shortcuts for multi-language development

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- General Shortcuts
-- =================

-- Quit
vim.keymap.set('n', '<C-q>', '<cmd>:q<CR>', {desc = "Quit"})

-- Save
vim.keymap.set('i', '<C-s>', '<cmd>:w<CR>', {desc = "Save file"})
vim.keymap.set('n', '<C-s>', '<cmd>:w<CR>', {desc = "Save file"})

-- Copy all text
vim.keymap.set('n', '<C-a>', '<cmd>%y+<CR>', {desc = "Copy all"})

-- Better window navigation
vim.keymap.set('n', '<C-h>', '<C-w>h', {desc = "Move to left window"})
vim.keymap.set('n', '<C-j>', '<C-w>j', {desc = "Move to bottom window"})
vim.keymap.set('n', '<C-k>', '<C-w>k', {desc = "Move to top window"})
-- vim.keymap.set('n', '<C-l>', '<C-w>l', {desc = "Move to right window"})

-- Resize windows
vim.keymap.set('n', '<C-Up>', ':resize -2<CR>', {desc = "Decrease window height"})
vim.keymap.set('n', '<C-Down>', ':resize +2<CR>', {desc = "Increase window height"})
vim.keymap.set('n', '<C-Left>', ':vertical resize -2<CR>', {desc = "Decrease window width"})
vim.keymap.set('n', '<C-Right>', ':vertical resize +2<CR>', {desc = "Increase window width"})

-- Clear search highlighting
vim.keymap.set('n', '<Esc>', ':nohlsearch<CR>', {desc = "Clear search highlight"})

-- Plugin-Specific Shortcuts
-- ==========================

-- NvimTree
vim.keymap.set('n', '<leader>e', ':NvimTreeToggle<CR>', {desc = "Toggle file explorer"})
vim.keymap.set('n', '<leader>tf', ':NvimTreeFocus<CR>', {desc = "Focus file explorer"})

-- BufferLine
vim.keymap.set('n', '<Tab>', ':BufferLineCycleNext<CR>', {desc = "Next buffer"})
vim.keymap.set('n', '<S-Tab>', ':BufferLineCyclePrev<CR>', {desc = "Previous buffer"})
vim.keymap.set('n', '<leader>x', ':BufferLinePickClose<CR>', {desc = "Pick buffer to close"})
vim.keymap.set('n', '<leader>bc', ':BufferLineCloseOthers<CR>', {desc = "Close other buffers"})

-- Telescope
vim.keymap.set('n', '<leader>ff', ':Telescope find_files<CR>', {desc = "Find files"})
vim.keymap.set('n', '<leader>fg', ':Telescope live_grep<CR>', {desc = "Live grep"})
vim.keymap.set('n', '<leader>fb', ':Telescope buffers<CR>', {desc = "Find buffers"})
vim.keymap.set('n', '<leader>fh', ':Telescope help_tags<CR>', {desc = "Help tags"})
vim.keymap.set('n', '<leader>fr', ':Telescope oldfiles<CR>', {desc = "Recent files"})

-- TodoList
vim.keymap.set('n', '<leader>td', ':TodoTelescope<CR>', {desc = "Todo list"})

-- Trouble (diagnostics)
vim.keymap.set('n', '<leader>xx', ':Trouble diagnostics toggle<CR>', {desc = "Toggle diagnostics"})
vim.keymap.set('n', '<leader>xd', ':Trouble diagnostics toggle filter.buf=0<CR>', {desc = "Document diagnostics"})

-- ToggleTerm
vim.keymap.set('n', '<leader>t', ':ToggleTerm direction=float<CR>', {desc = "Toggle terminal"})
vim.keymap.set('n', '<leader>th', ':ToggleTerm direction=horizontal<CR>', {desc = "Terminal horizontal"})
vim.keymap.set('n', '<leader>tv', ':ToggleTerm direction=vertical<CR>', {desc = "Terminal vertical"})

-- Git integration (if using lazygit or similar)
vim.keymap.set('n', '<leader>gg', ':ToggleTerm direction=float<CR>lazygit<CR>', {desc = "LazyGit"})

-- Code Actions & LSP (more mappings in plugins/lsp.lua)
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, {desc = "Code actions"})
vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, {desc = "Rename symbol"})

-- Mason
vim.keymap.set('n', '<leader>m', ':Mason<CR>', {desc = "Open Mason"})

-- Format
vim.keymap.set('n', '<leader>fm', function()
    vim.lsp.buf.format { async = true }
end, {desc = "Format file"})

-- Move lines up/down in visual mode
vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv", {desc = "Move line down"})
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv", {desc = "Move line up"})

-- Better indenting
vim.keymap.set('v', '<', '<gv', {desc = "Indent left"})
vim.keymap.set('v', '>', '>gv', {desc = "Indent right"})

-- Keep cursor centered when scrolling
vim.keymap.set('n', '<C-d>', '<C-d>zz', {desc = "Scroll down centered"})
vim.keymap.set('n', '<C-u>', '<C-u>zz', {desc = "Scroll up centered"})

-- Better paste (doesn't replace clipboard)
vim.keymap.set('v', 'p', '"_dP', {desc = "Paste without yanking"})
