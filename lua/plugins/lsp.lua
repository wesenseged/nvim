local luasnip = require("luasnip")

require("luasnip.loaders.from_vscode").lazy_load()

luasnip.filetype_extend("javascriptreact", { "html", "typescript" })
luasnip.filetype_extend("typescriptreact", { "html", "typescript" })

vim.lsp.on_type_formatting.enable()

vim.diagnostic.config({
	virtual_text = { prefix = "●", spacing = 2, source = "if_many" },
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "",
			[vim.diagnostic.severity.WARN] = "",
			[vim.diagnostic.severity.HINT] = "",
			[vim.diagnostic.severity.INFO] = "",
		},
	},
	underline = true,
	update_in_insert = false,
	severity_sort = true,
})

local capabilities = {
	workspace = {
		fileOperations = {
			didRename = true,
			willRename = true,
		},
	},
}

vim.lsp.config("*", {
	on_attach = function(client)
		client.server_capabilities.documentFormattingProvider = false
	end,
	capabilities = require("blink.cmp").get_lsp_capabilities(capabilities),
})

vim.lsp.config("vtsls", {
	cmd = { "vtsls", "--stdio" },
	filetypes = {
		"javascript",
		"javascriptreact",
		"typescript",
		"typescriptreact",
	},
	on_attach = function(client, bufnr)
		client.server_capabilities.documentFormattingProvider = false
		vim.diagnostic.enable(false, {
			bufnr = bufnr,
			ns_id = vim.lsp.diagnostic.get_namespace(client.id),
		})
	end,
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = {
				globals = { "vim" },
			},
		},
	},
})

vim.lsp.config("luau_lsp", {
	cmd = {
		"luau-lsp",
		"lsp",
		"--definitions:@noctalia=" .. vim.fn.getcwd() .. "/noctalia.d.luau",
	},
	filetypes = { "luau" },
	root_markers = { ".git" },
	settings = {
		["luau-lsp"] = {
			sourcemap = {
				enabled = false,
			},
		},
	},
})

vim.lsp.enable({
	"clangd",
	"qmlls",
	"zls",
})
