require("mason").setup()

require("mason-lspconfig").setup({
	ensure_installed = {
		"biome",
		"cssls",
		"html",
		"lua_ls",
		"luau_lsp",
		"tombi",
		"tailwindcss",
		"vtsls",
		"vimls",
	},
	automatic_enable = true,
})
