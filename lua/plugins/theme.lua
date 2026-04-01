return {
	"Mofiqul/vscode.nvim",
	priority = 1000, -- Ensures theme loads before other plugins
	config = function()
		local vscode = require("vscode")
		vscode.setup({
			-- Options: 'dark', 'light', or 'modern' (Modern is the newest VS Code look)
			style = "dark",

			-- Enable transparent background if you want your terminal color to show through
			transparent = false,

			-- Better integration with your existing plugins
			italic_comments = true,
			underline_links = true,
			disable_nvimtree_bg = true,
		})

		-- Load the colorscheme
		vscode.load()
	end,
}
