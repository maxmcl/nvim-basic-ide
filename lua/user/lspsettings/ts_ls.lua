-- vue_ls forwards all TypeScript work to a sibling ts_ls client, so ts_ls must
-- attach to vue buffers and needs @vue/typescript-plugin to understand them.
local vue_plugin = vim.fn.expand "~/.local/share/nvim/mason/packages/vue-language-server/node_modules/@vue/typescript-plugin"

return {
  filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
  init_options = {
    hostInfo = "neovim",
    plugins = {
      {
        name = "@vue/typescript-plugin",
        location = vue_plugin,
        languages = { "vue" },
      },
    },
  },
}
