require("stone").setup({
  variant = "dark", -- "base" | "dark" | "light"
  transparent_background = false,
  styles = {
    comments = { "italic" },
    functions = { "bold" },
  },
  integrations = {
    telescope = true,
  },
})

require("lualine").setup({
  options = {
    theme = "auto",
  },
})
