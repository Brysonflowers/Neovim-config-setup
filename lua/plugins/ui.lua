return {
	-- 0. The Theme: VS Code Dark Modern
	{
		"Mofiqul/vscode.nvim",
		priority = 1000,
		config = function()
			require("vscode").setup({
				style = "dark", -- options: 'dark', 'light', 'modern'
				transparent = false,
				italic_comments = true,
			})
			require("vscode").load()
		end,
	},

	-- 1. Tree-sitter: High-performance syntax highlighting
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter.configs").setup({
				-- Added "html" and "tsx" to ensure the parsers are always there
				ensure_installed = {
					"lua",
					"rust",
					"python",
					"c_sharp",
					"javascript",
					"bash",
					"markdown",
					"markdown_inline",
					"json",
					"html",
					"tsx",
					"vim",
					"regex",
				},
				highlight = { enabled = true },
				indent = { enabled = true },
				-- ADD THIS SECTION BELOW:
				autotag = {
					enable = true,
				},
			})
		end,
	},

	-- 2. Indent Guides: Vertical lines for code blocks
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		opts = {
			indent = { char = "▏" },
			scope = { enabled = true, show_start = true },
		},
	},

	-- 3. Symbols Outline: A "Map" of your current file
	{
		"simrat39/symbols-outline.nvim",
		cmd = "SymbolsOutline",
		keys = { { "<leader>cs", "<cmd>SymbolsOutline<cr>", desc = "Symbols Outline" } },
		opts = {},
	},

	-- 4. Breadcrumbs (LSP Context)
	{
		"SmiteshP/nvim-navic",
		dependencies = "neovim/nvim-lspconfig",
		opts = { lsp = { auto_attach = true } },
	},

	-- 5. Rainbow Delimiters: Color-coded brackets
	{ "HiPhish/rainbow-delimiters.nvim", event = "VeryLazy" },

	-- 6. Grug-far: Project-wide search and replace
	{
		"magicduck/grug-far.nvim",
		opts = { headerMaxWidth = 80 },
		keys = { { "<leader>rg", "<cmd>GrugFar<cr>", desc = "Project Search & Replace" } },
	},

	-- 7. Fuzzy Finder (Telescope)
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = {
			{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
			{ "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Search Text" },
		},
	},

	-- 8. Harpoon: Fast file switching
	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local harpoon = require("harpoon")
			harpoon:setup()
			vim.keymap.set("n", "<leader>ha", function()
				harpoon:list():add()
			end, { desc = "Harpoon Add" })
			vim.keymap.set("n", "<leader>hl", function()
				harpoon.ui:toggle_quick_menu(harpoon:list())
			end, { desc = "Harpoon Menu" })
			vim.keymap.set("n", "<C-1>", function()
				harpoon:list():select(1)
			end)
			vim.keymap.set("n", "<C-2>", function()
				harpoon:list():select(2)
			end)
			vim.keymap.set("n", "<C-3>", function()
				harpoon:list():select(3)
			end)
			vim.keymap.set("n", "<C-4>", function()
				harpoon:list():select(4)
			end)
		end,
	},

	-- UI Enhancements
	{ "j-hui/fidget.nvim", opts = { notification = { override_vim_notify = true } } },
	{ "folke/which-key.nvim", event = "VeryLazy", opts = { delay = 300 } },
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			options = {
				theme = "vscode", -- Switched from tokyonight to vscode
				section_separators = { left = "", right = "" },
				component_separators = { left = "", right = "" },
			},
		},
	},
	{ "stevearc/oil.nvim", opts = {}, keys = { { "-", "<CMD>Oil<CR>", desc = "Open parent directory" } } },
	{ "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },
	{ "kylechui/nvim-surround", version = "*", event = "VeryLazy", opts = {} },
	{ "numToStr/Comment.nvim", opts = {} },
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		opts = { modes = { search = { enabled = true } } },
		keys = {
			{
				"s",
				mode = { "n", "x", "o" },
				function()
					require("flash").jump()
				end,
				desc = "Flash",
			},
		},
	},

	-- ... (your existing plugins)

	-- Smooth Scrolling
	{
		"karb94/neoscroll.nvim",
		config = function()
			require("neoscroll").setup({
				-- All these are the standard VS Code style scroll keys
				mappings = { "<C-u>", "<C-d>", "<C-b>", "<C-f>", "<C-y>", "<C-e>", "zt", "zz", "zb" },
				hide_cursor = true, -- Hide cursor while scrolling
				stop_eof = true, -- Stop at end of file
				respect_scrolloff = false, -- Stop scrolling when the cursor reaches the scrolloff margin
				cursor_scrolls_alone = true, -- The cursor will keep on scrolling even if the window cannot scroll further
				easing_function = "quadratic", -- Smooth start and end
			})
		end,
	},

	-- 9. Auto-tag: Type <div> and get </div> automatically
	{
		"windwp/nvim-ts-autotag",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		config = function()
			require("nvim-ts-autotag").setup({
				opts = {
					enable_close = true,
					enable_rename = true,
				},
			})
		end,
	},
}
