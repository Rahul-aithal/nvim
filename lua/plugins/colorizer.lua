return {
	"catgoose/nvim-colorizer.lua",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		require("colorizer").setup({
			filetypes = { "*" },
			user_commands = true,
			options = {
				parsers = {
					names = { enable = true, lowercase = true, camelcase = true },
					hex = { default = true, rgb = true, rgba = true, rrggbb = true, rrggbbaa = true },
					rgb = { enable = true },
					hsl = { enable = true },
					tailwind = { enable = false },
				},
				display = {
					mode = "virtualtext",
					virtualtext = {
						char = "■",
						position = "before", -- VSCode-style: box comes BEFORE the color text
						hl_mode = "foreground",
					},
				},
			},
		})
	end,
}
