require("nvim-ts-autotag").setup({
  ensure_installed = {
    "lua",
    "javascript",
    "typescript",
    "tsx",
    "html",
    "css",
    "json",
    "yaml",
    "bash",
    "vim",
    "zig",
    "cpp"
  },
  highlight = { enable = true },
  indent = { enable = true },
})
