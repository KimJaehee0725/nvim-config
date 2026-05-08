return {
	{
		"nvim-tree/nvim-tree.lua",
		version = "*",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		keys = {
			{ "<leader>ee", "<cmd>NvimTreeToggle<cr>", desc = "Toggle explorer" },
			{ "<leader>ef", "<cmd>NvimTreeFindFile<cr>", desc = "Reveal current file" },
		},
		opts = {
			sort = { sorter = "case_sensitive" },
			view = { width = 32 },
			renderer = { group_empty = true },
			filters = { dotfiles = false },
			update_focused_file = { enable = true },
			git = { enable = true, ignore = false },
		},
	},
	{
		"nvim-telescope/telescope.nvim",
		cmd = "Telescope",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "make",
				cond = function()
					return vim.fn.executable("make") == 1
				end,
			},
		},
		keys = {
			{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
			{ "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
			{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find buffers" },
			{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
			{ "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
			{ "<leader>/", "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "Search buffer" },
		},
		opts = function()
			local actions = require("telescope.actions")
			return {
				defaults = {
					mappings = {
						i = {
							["<esc>"] = actions.close,
						},
					},
				},
			}
		end,
		config = function(_, opts)
			local telescope = require("telescope")
			telescope.setup(opts)
			pcall(telescope.load_extension, "fzf")
		end,
	},
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			on_attach = function(bufnr)
				local gs = package.loaded.gitsigns
				local function nmap(lhs, rhs, desc)
					vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
				end

				nmap("]h", gs.next_hunk, "Next git hunk")
				nmap("[h", gs.prev_hunk, "Previous git hunk")
				nmap("<leader>hs", gs.stage_hunk, "Stage hunk")
				nmap("<leader>hr", gs.reset_hunk, "Reset hunk")
				nmap("<leader>hp", gs.preview_hunk, "Preview hunk")
				nmap("<leader>hb", gs.blame_line, "Blame line")
			end,
		},
	},
	{
		"numToStr/Comment.nvim",
		keys = { "gc", "gb" },
		opts = {},
	},
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		opts = {},
	},
	{
		"folke/todo-comments.nvim",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = {
			{
				"]t",
				function()
					require("todo-comments").jump_next()
				end,
				desc = "Next todo comment",
			},
			{
				"[t",
				function()
					require("todo-comments").jump_prev()
				end,
				desc = "Previous todo comment",
			},
			{ "<leader>ft", "<cmd>TodoTelescope<cr>", desc = "Find todo comments" },
		},
		opts = {},
	},
}
