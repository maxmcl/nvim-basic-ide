local parsers = {
  "lua",
  "markdown",
  "markdown_inline",
  "bash",
  "python",
  "typescript",
  "tsx",
  "javascript",
  "css",
  "html",
  "json",
  "c",
  "cpp",
  "rust",
}

local MIN_CLI_VERSION = { 0, 26, 1 }

local function usable_tree_sitter_cli()
  if vim.fn.executable "tree-sitter" ~= 1 then
    return false
  end

  -- A wrong-architecture binary fails to spawn at all, which throws.
  local ok, out = pcall(function()
    return vim.system({ "tree-sitter", "--version" }, { text = true }):wait()
  end)
  if not ok or out.code ~= 0 then
    return false
  end

  local version = vim.version.parse(out.stdout or "", { strict = false })
  return version ~= nil and vim.version.ge(version, MIN_CLI_VERSION)
end

local M = {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
}

function M.config()
  require("nvim-treesitter").setup()

  -- Parsers compile via `tree-sitter build`, which fails only after every
  -- tarball is downloaded, so probe once instead of re-fetching on each launch.
  if usable_tree_sitter_cli() then
    require("nvim-treesitter").install(parsers)
  end

  -- Parser names are not filetypes: tsx serves typescriptreact, bash serves sh.
  local filetypes = {}
  for _, parser in ipairs(parsers) do
    vim.list_extend(filetypes, vim.treesitter.language.get_filetypes(parser))
  end

  vim.api.nvim_create_autocmd("FileType", {
    pattern = filetypes,
    callback = function(args)
      if not pcall(vim.treesitter.start, args.buf) then
        return
      end
      vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
  })
end

return M
