local keymap = vim.keymap

-- Remap window navigation to <\-h>, <\-j>, <\-k>, and <\-l>
vim.api.nvim_set_keymap("n", "sh", "<C-w>h", { noremap = true, silent = true, desc = "Focus on left Split" })
vim.api.nvim_set_keymap("n", "sj", "<C-w>j", { noremap = true, silent = true, desc = "Focus on bottom Split" })
vim.api.nvim_set_keymap("n", "sk", "<C-w>k", { noremap = true, silent = true, desc = "Focus on top Split" })
vim.api.nvim_set_keymap("n", "sl", "<C-w>l", { noremap = true, silent = true, desc = "Focus on right Split" })

-- General keymaps
keymap.set("n", "x", '"_x', { desc = "Delete single character without copying into register" })
keymap.set("n", "<C-a>", "gg<S-v>G", { desc = "Select all" })
keymap.set("n", "dw", 'vb"_d', { desc = "Delete word without yank" })

-- Window management
keymap.set("n", "sv", "<C-w>v", { desc = "Split window vertically" })
keymap.set("n", "ss", "<C-w>s", { desc = "Split window horizontally" })
keymap.set("n", "se", "<C-w>=", { desc = "Make splits equal size" })
keymap.set("n", "sc", ":close<CR>", { desc = "Close current split" })

-- Folding shortcuts using s prefix
keymap.set("n", "so", "zo", { desc = "Open fold" })
keymap.set("n", "sp", "zc", { desc = "Close fold" })
keymap.set("n", "sO", "zR", { desc = "Open all folds" })
keymap.set("n", "sP", "zM", { desc = "Close all folds" })
keymap.set("n", "sfj", "zj", { desc = "Next fold" })
keymap.set("n", "sfk", "zk", { desc = "Previous fold" })

-- Tab navigation and control
vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>", { silent = true, desc = "Go to next buffer" })
vim.keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>", { silent = true, desc = "Go to previous buffer" })
vim.keymap.set("n", "<leader>bp", "<Cmd>BufferLineTogglePin<CR>", { silent = true, desc = "Toggle Pin" })
vim.keymap.set("n", ";x", "<Cmd>BufferLineCloseOthers<CR>", { silent = true, desc = "Delete Non-Pinned Buffers" })
vim.keymap.set("n", ";z", "<Cmd>BufferLineCloseLeft<CR>", { silent = true, desc = "Delete Buffers to the Left" })
vim.keymap.set("n", ";c", "<Cmd>BufferLineCloseRight<CR>", { silent = true, desc = "Delete Buffers to the Right" })
vim.keymap.set("n", "[b", "<cmd>BufferLineMovePrev<cr>", { silent = true, desc = "Move buffer prev" })
vim.keymap.set("n", "]b", "<cmd>BufferLineMoveNext<cr>", { silent = true, desc = "Move buffer next" })

-- Git
vim.keymap.set("n", "<leader>gp", ":Gitsigns preview_hunk<CR>", { desc = "Git Preview" })
vim.keymap.set("n", "<leader>gt", ":Gitsigns toggle_current_line_blame<CR>", { desc = "Git Blame" })
-- vim.keymap.set("n", "<leader>gs", require("gitsigns").stage_hunk, { desc = "Stage Git hunk" })
-- vim.keymap.set("n", "<leader>gr", require("gitsigns").reset_hunk, { desc = "Reset Git hunk" })

-- Telescope
keymap.set("n", ";f", "<cmd>Telescope find_files<cr>", { desc = "Fuzzy find files in cwd" })
keymap.set("n", ";r", "<cmd>Telescope oldfiles<cr>", { desc = "Fuzzy find recent files" })
keymap.set("n", ";l", "<cmd>Telescope live_grep<cr>", { desc = "Find string in cwd" })
keymap.set("n", ";g", "<cmd>Telescope git_status<cr>", { desc = "List git status for current directory" })
keymap.set("n", ";t", "<cmd>Telescope colorscheme<cr>", { desc = "Colorscheme browser" })
keymap.set("n", ";w", "<cmd>Telescope grep_string<cr>", { desc = "Find string under cursor in cwd" })
keymap.set("n", ";k", "<cmd>Telescope keymaps<cr>", { desc = "List all keymaps" })
keymap.set("n", ";a", "<cmd>Telescope buffers<cr>", { desc = "List of active buffers" })

-- File manager
keymap.set("n", ";s", function()
	require("oil").open_float()
end, { desc = "Open Oil floating window" })

-- Additional plugin keymaps will be added in their respective config files

-- LSP keymaps
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local opts = { buffer = args.buf, silent = true }

		local map = function(lhs, rhs, desc)
			keymap.set(
				"n",
				lhs,
				rhs,
				vim.tbl_extend("force", opts, {
					desc = desc,
				})
			)
		end

		-- Navigation
		map("gd", vim.lsp.buf.definition, "Go to Definition")
		map("gD", vim.lsp.buf.declaration, "Go to Declaration")
		map("gi", vim.lsp.buf.implementation, "Go to Implementation")
		map("gt", vim.lsp.buf.type_definition, "Go to Type Definition")
		map("gr", vim.lsp.buf.references, "Show References")

		-- Lspsaga
		map("K", "<cmd>Lspsaga hover_doc<CR>", "Hover Documentation")
		map("gp", "<cmd>Lspsaga peek_definition<CR>", "Peek Definition")
		map("gP", "<cmd>Lspsaga peek_type_definition<CR>", "Peek Type Definition")
		map("ca", "<cmd>Lspsaga code_action<CR>", "Code Action")
		map("go", "<cmd>Lspsaga outline<CR>", "Symbol Outline")
		map("gf", "<cmd>Lspsaga finder<CR>", "LSP Finder")

		-- Diagnostics
		map("<leader>d", vim.diagnostic.open_float, "Show Diagnostic")
		map("[d", vim.diagnostic.goto_prev, "Previous Diagnostic")
		map("]d", vim.diagnostic.goto_next, "Next Diagnostic")

		-- Rename
		map("<leader>rn", vim.lsp.buf.rename, "Rename Symbol")
	end,
})
