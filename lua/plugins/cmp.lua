local cmp = require("blink.cmp")
cmp.build():pwait()
cmp.setup({
	keymap = {
		preset = "enter",

		["<Tab>"] = {
			-- "select_next",
			"snippet_forward",
			"fallback",
		},

		["<S-Tab>"] = {
			-- "select_prev",
			"snippet_backward",
			"fallback",
		},
	},
	snippets = {
		preset = "luasnip",
	},
	appearance = {
		nerd_font_variant = "mono",
	},
	completion = {
		documentation = {
			auto_show = true,
		},
	},
	sources = {
		default = { "lsp", "snippets", "path", "buffer" },
		providers = {
			lsp = {
				score_offset = 100,
			},
			snippets = {
				score_offset = 80,
			},
			path = {
				score_offset = 50,
			},
			buffer = {
				score_offset = 0,
			},
		},
	},
})
