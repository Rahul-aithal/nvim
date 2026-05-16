return {
	"nvim-telescope/telescope.nvim",
	lazy = true,
	version = false, -- use latest master
	dependencies = {
		"nvim-lua/plenary.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
			cond = function()
				return vim.fn.executable("make") == 1
			end,
		},
		{ "nvim-telescope/telescope-ui-select.nvim" },
		{ "nvim-tree/nvim-web-devicons" },
	},
	config = function()
		local actions = require("telescope.actions")

		require("telescope").setup({
			defaults = {
				sorting_strategy = "ascending",
				layout_config = {
					horizontal = {
						prompt_position = "top",
						preview_width = 0.55,
					},
				},
				mappings = {
					i = {
						["<C-k>"] = actions.move_selection_previous,
						["<C-j>"] = actions.move_selection_next,
						["<C-l>"] = actions.select_default,
						["<C-b>"] = actions.preview_scrolling_up,
						["<C-f>"] = actions.preview_scrolling_down,
					},
					n = {
						["q"] = actions.close,
					},
				},
			},
			pickers = {
				find_files = {
					hidden = true,
					file_ignore_patterns = { "node_modules", "%.git", "%.venv" },
				},
				live_grep = {
					additional_args = { "--hidden" },
					file_ignore_patterns = { "node_modules", "%.git", "%.venv" },
				},
			},
			extensions = {
				["ui-select"] = {
					require("telescope.themes").get_dropdown(),
				},
			},
		})

		pcall(require("telescope").load_extension, "fzf")
		pcall(require("telescope").load_extension, "ui-select")

		local builtin = require("telescope.builtin")
		vim.keymap.set("n", "<leader>sf", builtin.find_files, { desc = "Telescope: Find Files" })
		vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "Telescope: Live Grep" })
		vim.keymap.set("n", "<leader>sb", builtin.buffers, { desc = "Telescope: Buffers" })
		vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "Telescope: Help Tags" })
		vim.keymap.set("n", "<leader>sr", builtin.oldfiles, { desc = "Telescope: Recent Files" })
		vim.keymap.set("n", "<leader>sk", builtin.keymaps, { desc = "Telescope: Keymaps" })
		vim.keymap.set("n", "<leader>sw", builtin.grep_string, { desc = "Telescope: Grep Word" })
		vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "Telescope: Diagnostics" })
		vim.keymap.set("n", "<leader>ss", builtin.builtin, { desc = "Telescope: Pickers" })
		vim.keymap.set("n", "<leader><leader>", builtin.buffers, { desc = "Telescope: Buffers" })
		vim.keymap.set("n", "<leader>/", function()
			builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
				winblend = 10,
				previewer = false,
			}))
		end, { desc = "Telescope: Fuzzy Buffer" })
	end,
}
