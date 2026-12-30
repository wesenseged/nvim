local opt = vim.opt

-- Set leader to <Space>
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Mouse
opt.mouse = ""

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Tabs & indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true

-- Line wrapping
opt.wrap = false

-- Search settings
opt.ignorecase = true
opt.smartcase = true

-- Cursor line
opt.cursorline = true

-- Appearance
opt.signcolumn = "yes"

-- Backspace
opt.backspace = "indent,eol,start"

-- Clipboard
opt.clipboard:append("unnamedplus")

-- Split windows
opt.splitright = true
opt.splitbelow = true

-- Consider - as part of keyword
opt.iskeyword:append("-")

-- Disable swapfile
opt.swapfile = false

-- folding
opt.foldmethod = "indent"
opt.foldenable = true
opt.foldlevel = 99
opt.foldlevelstart = 99

-- Statusline
local function status_diagnostics()
	local errors = #vim.diagnostic.get(0, {
		severity = vim.diagnostic.severity.ERROR,
	})

	local warnings = #vim.diagnostic.get(0, {
		severity = vim.diagnostic.severity.WARN,
	})

	return string.format("%%#DiagnosticError# (x) %d  %%#DiagnosticWarn# (!) %d %%#StatusLine#", errors, warnings)
end

_G.status_diagnostics = status_diagnostics

vim.opt.laststatus = 3

vim.opt.statusline = table.concat({
	" %f %m",
	"%=",
	"%{get(b:, 'gitsigns_head', '')} ",
	"%{%v:lua.status_diagnostics()%}",
	" | %y | %l:%c ",
})

-- disable all providers and warnings
vim.g.loaded_node_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_python3_provider = 0
