local M = {
  "folke/tokyonight.nvim",
  lazy = false, -- make sure we load this during startup if it is your main colorscheme
  priority = 1000, -- make sure to load this before all the other start plugins
  commit = "67afeaf7fd6ebba000633e89f63c31694057edde",
}

function M.config()
  vim.cmd.colorscheme "tokyonight-day"
  -- vim.cmd.colorscheme "tokyonight"
end

return M
