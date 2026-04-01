return {
	"nvim-tree/nvim-tree.lua",
	dependencies = { "nvim-tree/nvim-web-devicons" }, -- Adds file icons
	config = function()
		require("nvim-tree").setup({
			view = { width = 30 },
			renderer = { group_empty = true },
		})
		-- Using the modern lua keymap style
		vim.keymap.set("n", "<C-n>", ":NvimTreeToggle<CR>", { desc = "Toggle File Explorer" })
	end,
}
