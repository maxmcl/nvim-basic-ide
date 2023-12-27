local servers = {
	"sumneko_lua",
  "clangd",
	"cssls",
	"html",
	"pyright",
	"bashls",
	"jsonls",
	"yamlls",
  "rust_analyzer",
  "tsserver",
  "volar",
}

local settings = {
	ui = {
		border = "none",
		icons = {
			package_installed = "◍",
			package_pending = "◍",
			package_uninstalled = "◍",
		},
	},
	log_level = vim.log.levels.INFO,
	max_concurrent_installers = 4,
}

require("mason").setup(settings)
require("mason-lspconfig").setup({
	ensure_installed = servers,
	automatic_installation = true,
})

local lspconfig_status_ok, lspconfig = pcall(require, "lspconfig")
if not lspconfig_status_ok then
	return
end

local function load_local_config_if_exists(server)
  local local_config_path = lspconfig.util.path.join(vim.loop.cwd(), ".vim", server .. ".settings")
  local opts = {}
  if lspconfig.util.path.exists(local_config_path) and lspconfig.util.path.is_file(local_config_path) then
    print("Found local config: ", local_config_path)
    local content = loadfile(local_config_path, "t")()
    print("Content = " .. vim.inspect(content))
    opts = vim.tbl_deep_extend("force", content, opts)
  end
  return opts
end


for _, server in pairs(servers) do
  local opts = {}
	opts = {
		on_attach = require("user.lsp.handlers").on_attach,
		capabilities = require("user.lsp.handlers").capabilities,
	}

	server = vim.split(server, "@")[1]

	local require_ok, conf_opts = pcall(require, "user.lsp.settings." .. server)
	if require_ok then
		opts = vim.tbl_deep_extend("force", conf_opts, opts)
	end
  opts = vim.tbl_deep_extend("force", load_local_config_if_exists(server), opts)
	lspconfig[server].setup(opts)
end
