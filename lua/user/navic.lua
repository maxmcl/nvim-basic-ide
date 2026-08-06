local M = {
  "SmiteshP/nvim-navic",
}

function M.config()
  local icons = require "user.icons"
  require("nvim-navic").setup {
    icons = icons.kind,
    highlight = true,
    lsp = {
      auto_attach = true,
      -- vue buffers attach both vue_ls and ts_ls; navic warns without a preference.
      preference = { "vue_ls", "ts_ls" },
    },
    click = true,
    separator = " " .. icons.ui.ChevronRight .. " ",
    depth_limit = 0,
    depth_limit_indicator = "..",
  }
end

return M
