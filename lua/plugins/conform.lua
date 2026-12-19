require("conform").setup({
	formatters_by_ft = {
		c = { "clang_format" },
		cpp = { "clang_format" },
		css = { "prettier" },
		html = { "prettier" },
		javascript = { "biome-chech" },
		javascriptreact = { "biome-chech" },
		json = { "biome-chech" },
		lua = { "stylua" },
		luau = { "stylua" },
		toml = { "tombi" },
		typescript = { "biome-chech" },
		typescriptreact = { "biome-check" },
		qml = { "qmlformat" },
		zig = { "zigfmt" },
	},
	formatters = {
		biome = {
			command = "biome",
			args = { "format", "--stdin-file-path", "$FILENAME" },
			stdin = true,
		},
	},
	format_on_save = {
		lsp_format = "fallback",
	},
})
