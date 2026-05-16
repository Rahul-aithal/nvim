return {
	"lewis6991/gitsigns.nvim",
	lazy = false,
	config = function()
		require("gitsigns").setup({
			signs = {
				add = { text = "│" },
				change = { text = "│" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
				untracked = { text = "┆" },
			},
			current_line_blame = false, -- toggle with keymap below
			current_line_blame_opts = {
				delay = 500,
			},

			on_attach = function(bufnr)
				local gs = package.loaded.gitsigns
				local opts = { buffer = bufnr }

				-- navigation
				vim.keymap.set("n", "]h", gs.next_hunk, vim.tbl_extend("force", opts, { desc = "Git: Next Hunk" }))
				vim.keymap.set("n", "[h", gs.prev_hunk, vim.tbl_extend("force", opts, { desc = "Git: Prev Hunk" }))

				-- actions
				vim.keymap.set(
					"n",
					"<leader>gs",
					gs.stage_hunk,
					vim.tbl_extend("force", opts, { desc = "Git: Stage Hunk" })
				)
				vim.keymap.set(
					"n",
					"<leader>gr",
					gs.reset_hunk,
					vim.tbl_extend("force", opts, { desc = "Git: Reset Hunk" })
				)
				vim.keymap.set(
					"n",
					"<leader>gS",
					gs.stage_buffer,
					vim.tbl_extend("force", opts, { desc = "Git: Stage Buffer" })
				)
				vim.keymap.set(
					"n",
					"<leader>gu",
					gs.undo_stage_hunk,
					vim.tbl_extend("force", opts, { desc = "Git: Undo Stage Hunk" })
				)
				vim.keymap.set(
					"n",
					"<leader>gp",
					gs.preview_hunk,
					vim.tbl_extend("force", opts, { desc = "Git: Preview Hunk" })
				)
				vim.keymap.set(
					"n",
					"<leader>gb",
					gs.toggle_current_line_blame,
					vim.tbl_extend("force", opts, { desc = "Git: Toggle Blame" })
				)
				vim.keymap.set(
					"n",
					"<leader>gd",
					gs.diffthis,
					vim.tbl_extend("force", opts, { desc = "Git: Diff This" })
				)
			end,
		})
	end,
}
