return {
	-- 1. Mason: The "App Store" for LSPs
	{
		"williamboman/mason.nvim",
		opts = {},
	},
	{
		"williamboman/mason-lspconfig.nvim",
		opts = {
			ensure_installed = {
				"basedpyright",
				"lua_ls",
				"ts_ls",
				"gopls",
				"rust_analyzer",
				"clangd",
				"html",
				"cssls",
				"jdtls",
			},
		},
	},

	-- 2. Blink.cmp: Ultra-fast completion engine
	{
		"saghen/blink.cmp",
		version = "*",
		opts = {
			keymap = { preset = "default" }, -- Tab to cycle, Enter to confirm
			appearance = { use_nvim_cmp_as_default = true },
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},
		},
	},

	-- 3. LSP Config: The brain connecting everything
	{
		"neovim/nvim-lspconfig",
		dependencies = { "saghen/blink.cmp" },
		config = function()
			local lspconfig = require("lspconfig")
			local capabilities = require("blink.cmp").get_lsp_capabilities()

			-- Setup all your servers with the high-speed capabilities
			local servers = { "basedpyright", "lua_ls", "ts_ls", "gopls", "rust_analyzer", "clangd", "html", "cssls", "jdtls" }
			for _, server in ipairs(servers) do
				lspconfig[server].setup({ capabilities = capabilities })
			end
		end,
	},
}
