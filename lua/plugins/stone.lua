require("stone").setup({
	variant = "dark", -- "base" | "dark" | "light"
	transparent_background = true,
	styles = {
		comments = { "italic" },
		functions = { "bold" },
	},
	integrations = {
		telescope = true,
	},
})
