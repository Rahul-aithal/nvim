return {
	"nvim-mini/mini.nvim",
	lazy = false,
	config = function()
		-- comment/uncomment with gcc and gc
		require("mini.comment").setup({
			-- mappings = {
			-- 	comment_line = "",
			-- 	comment = "",
			-- },
		})
		-- trim trailing whitespace
		require("mini.trailspace").setup({})
		-- surround text: sa=add, sd=delete, sr=replace
		require("mini.surround").setup({})
		-- better text objects: daf=delete function, vac=select class
		require("mini.ai").setup({})
		--
		-- jump to next/prev bracket, quote etc with [ and ]
		require("mini.bracketed").setup({})
		-- move any selection in any direction with Alt+hjkl
		require("mini.move").setup({})
		-- show icons (used by neo-tree, telescope etc)
		require("mini.icons").setup({})
		-- -- indent scope line (commented, can be distracting)
		-- require("mini.indentscope").setup({})
		-- -- smooth cursor animations (commented, can be distracting)
		-- require("mini.animate").setup({})
		-- -- file manager alternative to neo-tree (commented)
		-- require("mini.files").setup({})
	end,
}
