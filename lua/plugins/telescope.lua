local telescope = require("telescope")
local actions = require("telescope.actions")
local previewers = require("telescope.previewers")
local Job = require("plenary.job")

telescope.setup({
  defaults = {
    buffer_previewer_maker = function(filepath, bufnr, opts)
      filepath = vim.fn.expand(filepath)
      Job:new({
        command = "file",
        args = { "--mime-type", "-b", filepath },
        on_exit = function(j)
          local mime_type = j:result()[1]
          if mime_type and not vim.startswith(mime_type, "text") then
            return
          else
            previewers.buffer_previewer_maker(filepath, bufnr, opts)
          end
        end,
      }):sync()
    end,
    mappings = {
      i = {
        ["<C-k>"] = actions.move_selection_previous,
        ["<C-j>"] = actions.move_selection_next,
        ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
      },
      n = {}
    },
  },
})
