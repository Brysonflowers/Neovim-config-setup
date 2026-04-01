-- formatter.lua
return {
	-- Add mason.nvim for easy tool installation
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},

	-- Add conform.nvim for formatting
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		dependencies = { "mason.nvim" },
		config = function()
			local conform = require("conform")
			conform.setup({
				formatters_by_ft = {
					javascript = { "prettier" },
					typescript = { "prettier" },
					javascriptreact = { "prettier" },
					typescriptreact = { "prettier" },
					css = { "prettier" },
					html = { "prettier" },
					json = { "prettier" },
					yaml = { "prettier" },
					markdown = { "prettier" },
					rust = { "rustfmt" },
					python = { "black" }, -- Added for Python
					lua = { "stylua" },
					java = { "google-java-format" },
				},
				format_on_save = {
					timeout_ms = 500,
					lsp_fallback = true, -- Fallback to LSP formatting if conform fails
				},
			})

			-- Ensure that the formatters are installed
			local mason_registry = require("mason-registry")
			local ensure_installed = { "prettier", "rustfmt", "stylua", "black", "google-java-format" } -- Added black and google-java-format
			for _, pkg_name in ipairs(ensure_installed) do
				local pkg = mason_registry.get_package(pkg_name)
				if not pkg:is_installed() then
					pkg:install()
				end
			end
		end,
	},
}

