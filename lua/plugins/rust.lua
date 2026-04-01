return {
	"mrcjkb/rustaceanvim",
	version = "^5", -- Recommended for Neovim 0.10+
	lazy = false, -- This plugin is already lazy-loaded by filetype
	config = function()
		vim.g.rustaceanvim = {
			-- Server configuration
			server = {
				on_attach = function(client, bufnr)
					-- You can add Rust-specific keymaps here
					vim.keymap.set("n", "<leader>ca", function()
						vim.cmd.RustLsp("codeAction")
					end, { desc = "Rust Code Action", buffer = bufnr })
					vim.keymap.set("n", "K", function()
						vim.cmd.RustLsp({ "hover", "actions" })
					end, { desc = "Rust Hover", buffer = bufnr })
				end,
				default_settings = {
					["rust-analyzer"] = {
						checkOnSave = {
							command = "clippy", -- Better linting than standard 'check'
						},
					},
				},
			},
		}
	end,
}
