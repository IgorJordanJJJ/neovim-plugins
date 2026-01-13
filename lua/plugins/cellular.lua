
-- ============================================================================
-- Cellular Automaton - Fun Animations
-- ============================================================================

-- Add keymap for fun animation
vim.keymap.set("n", "<leader>fml", "<cmd>CellularAutomaton make_it_rain<CR>", {desc = "Make it rain"})
vim.keymap.set("n", "<leader>gol", "<cmd>CellularAutomaton game_of_life<CR>", {desc = "Game of life"})
