require("config.options")
require("config.keymaps")
require("config.autocmds")
require("components.statusline")
require("components.tabs")
require("components.terminal")

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)
vim.env.PATH = vim.fn.stdpath("data") .. "/mason/bin:" .. vim.env.PATH
require("lazy").setup({
	require("plugins.treesitter"),
	require("plugins.nvimtree"),
	require("plugins.telescope"),
	require("plugins.lint"),
	require("plugins.formate"),
	require("plugins.lsp"),
	require("plugins.autocompletion"),
	require("plugins.mini"),
	require("plugins.gitsings"),
	require("plugins.colorizer"),
	require("plugins.misc"),
	require("plugins.bufferline"),
})
