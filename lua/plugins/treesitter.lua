require("nvim-autopairs").setup()
require("nvim-surround").setup()
require("nvim-ts-autotag").setup({
	ensure_installed = {
		"lua",
		"luau",
		"javascript",
		"typescript",
		"tsx",
		"html",
		"css",
		"json",
		"yaml",
		"bash",
		"vim",
		"toml",
		"zig",
		"cpp",
	},
	highlight = { enable = true },
	indent = { enable = true },
})
