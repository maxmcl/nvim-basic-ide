local M = {
  "lukas-reineke/indent-blankline.nvim",
  event = "VeryLazy",
  -- v3.9.1; a major bump reshapes the options below, so verify before changing.
  commit = "d28a3f70721c79e3c5f6693057ae929f3d9c0a03",
  main = "ibl",
}

function M.config()
  local icons = require "user.icons"

  require("ibl").setup {
    indent = { char = icons.ui.LineMiddle },
    scope = {
      enabled = true,
      char = icons.ui.LineMiddle,
    },
    whitespace = {
      remove_blankline_trail = true,
    },
    exclude = {
      filetypes = {
        "help",
        "startify",
        "dashboard",
        "lazy",
        "neogitstatus",
        "NvimTree",
        "Trouble",
        "text",
      },
      buftypes = { "terminal", "nofile" },
    },
  }
end

return M
