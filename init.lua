-- lazy.nvim bootstrap
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"https://github.com/folke/lazy.nvim.git",
		"--branch=stable", -- latest stable release
		lazypath,
	})
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup("plugins")

vim.opt.number = true
vim.opt.clipboard = "unnamedplus"

-- LSP Navigation Keymaps
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to Definition" })
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Show Documentation" })
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename variable" })
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Actions" })

-- VS Code Pop Line Numbers
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true

-- Active line = VS Code Function Yellow
vim.api.nvim_set_hl(0, "CursorLineNr", { fg = "#DCDCAA", bold = true })
-- Other lines = VS Code Keyword Blue
vim.api.nvim_set_hl(0, "LineNr", { fg = "#569CD6", bold = true })
-- Very subtle background bar
vim.api.nvim_set_hl(0, "CursorLine", { bg = "#2D2D2D" })

vim.opt.scrolloff = 10 -- Keeps 10 lines of context above/below cursor
vim.opt.sidescrolloff = 8 -- Keeps 8 columns of context to the left/right

-- ---------------------------------------------------------------------------
-- Clipboard & Deletion Fixes
-- ---------------------------------------------------------------------------

-- 1. Delete without yanking (copying) to the clipboard
-- This applies to 'd', 'D', 'c', and 'C'
vim.keymap.set({ "n", "x" }, "d", '"_d', { desc = "Delete without copying" })
vim.keymap.set({ "n", "x" }, "D", '"_D', { desc = "Delete line without copying" })
vim.keymap.set({ "n", "x" }, "c", '"_c', { desc = "Change without copying" })
vim.keymap.set({ "n", "x" }, "C", '"_C', { desc = "Change line without copying" })
vim.keymap.set({ "n", "x" }, "x", '"_x', { desc = "Delete char without copying" })

-- 2. "Smart" Paste: Prevent pasting over text from overwriting your clipboard
-- This is the most important one for VS Code users
vim.keymap.set("x", "p", [["_dP]], { desc = "Paste without overwriting clipboard" })

-- 3. If you still WANT to "Cut" (copy while deleting), use 'x' or remap 'm'
-- Since we mapped 'x' above to be quiet, let's map 'm' as a dedicated 'Cut'
vim.keymap.set({ "n", "x" }, "m", "d", { desc = "Cut (Actual delete and copy)" })
vim.keymap.set("n", "mm", "dd", { desc = "Cut line" })

-- Press Esc to clear search highlights
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })
