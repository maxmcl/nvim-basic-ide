local M = {
  "cbochs/grapple.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  commit = "ab274a3bfb674442d57fca05df866b71895853bc"
}

function M.config()
  require "grapple"
end

return M
