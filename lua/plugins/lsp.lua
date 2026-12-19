local luasnip = require("luasnip")

require("luasnip.loaders.from_vscode").lazy_load()

luasnip.filetype_extend("javascriptreact", { "html", "typescript" })
luasnip.filetype_extend("typescriptreact", { "html", "typescript" })

vim.lsp.on_type_formatting.enable()

vim.diagnostic.config({
	virtual_text = { prefix = "●", spacing = 2, source = "if_many" },
	signs = {
		active = {
			{ name = "DiagnosticSignError", text = "" },
			{ name = "DiagnosticSignWarn", text = "" },
			{ name = "DiagnosticSignHint", text = "" },
			{ name = "DiagnosticSignInfo", text = "" },
		},
	},
	underline = true,
	update_in_insert = false,
	severity_sort = true,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)

		if client and client.server_capabilities.inlayHintProvider then
			vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
		end

		local opts = { buffer = args.buf }
		vim.keymap.set("n", ";d", vim.lsp.buf.definition, opts)
		vim.keymap.set("n", "gd", vim.lsp.buf.declaration, opts)
		vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
		vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
	end,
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
	on_attach = function(client)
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
