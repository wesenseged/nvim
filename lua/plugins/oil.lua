require("oil").setup({
	float = {
		border = "rounded",
		preview_split = "right",
	},
	keymaps = {
		["h"] = { "actions.parent", mode = "n" },
		["q"] = { "actions.close", mode = "n" },
		["<C-p>"] = "actions.preview",
	},
	view_options = {
		show_hidden = true,
	},
})
