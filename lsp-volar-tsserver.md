```lua
return {
  -- This plugin spec tells LazyVim to load this after mason-lspconfig
  "williamboman/mason-lspconfig.nvim",
  opts = {
    handlers = {
      -- Default handler for all servers
      function(server_name)
        require("lspconfig")[server_name].setup {}
      end,
      -- Custom handler for volar
      ["volar"] = function()
        require("lspconfig").volar.setup {
          filetypes = { "vue" },
        }
      end,
      -- Custom handler for tsserver
      ["tsserver"] = function()
        require("lspconfig").tsserver.setup {
          filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
          on_attach = function(client, bufnr)
            client.server_capabilities.documentHighlightProvider = false
            client.server_capabilities.semanticTokensProvider = nil
          end,
        }
      end,
    },
  },
}
```
