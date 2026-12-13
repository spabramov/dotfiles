local servers = {
  "lua_ls",
  "basedpyright",
  "rust_analyzer",
  "gopls",
  "yamlls",
  "taplo",
  "terraformls",
  "marksman",
  "yamake-lsp",
  "intelephense",
  "just",
}

local function check_lsp_capabilities()
  local bufnr = vim.api.nvim_get_current_buf()
  local clients = vim.lsp.get_clients({ bufnr = bufnr })

  if #clients == 0 then
    print("No LSP clients attached")
    return
  end

  for _, client in ipairs(clients) do
    print("Capabilities for " .. client.name .. ":")
    local caps = client.server_capabilities

    local capability_list = {
      { "Completion", caps.completionProvider },
      { "Hover", caps.hoverProvider },
      { "Signature Help", caps.signatureHelpProvider },
      { "Go to Definition", caps.definitionProvider },
      { "Go to Declaration", caps.declarationProvider },
      { "Go to Implementation", caps.implementationProvider },
      { "Go to Type Definition", caps.typeDefinitionProvider },
      { "Find References", caps.referencesProvider },
      { "Document Highlight", caps.documentHighlightProvider },
      { "Document Symbol", caps.documentSymbolProvider },
      { "Workspace Symbol", caps.workspaceSymbolProvider },
      { "Code Action", caps.codeActionProvider },
      { "Code Lens", caps.codeLensProvider },
      { "Document Formatting", caps.documentFormattingProvider },
      { "Document Range Formatting", caps.documentRangeFormattingProvider },
      { "Rename", caps.renameProvider },
      { "Folding Range", caps.foldingRangeProvider },
      { "Selection Range", caps.selectionRangeProvider },
    }

    for _, cap in ipairs(capability_list) do
      local status = cap[2] and "✓" or "✗"
      print(string.format("  %s %s", status, cap[1]))
    end
    print("")
  end
end

local function setup_lsp_attach()
  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
    callback = function(event)
      local client = vim.lsp.get_client_by_id(event.data.client_id)
      local map = function(keys, func, desc) vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc }) end

      map("K", vim.lsp.buf.hover, "Hover Documentation")
      map("<leader>k", vim.lsp.buf.hover, "Hover Documentation")
      map("gs", vim.lsp.buf.signature_help, "Signature Documentation")
      map("<leader>a", vim.lsp.buf.code_action, "Code Action")
      map("<leader>r", vim.lsp.buf.rename, "Rename")

      local function supports_method(clnt, method, bufnr) return clnt and clnt:supports_method(method, bufnr) end

      if supports_method(client, vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
        map(
          "<leader>uh",
          function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }), {
              bufnr = event.buf,
            })
          end,
          "Toggle Inlay [H]ints"
        )
      end

      if supports_method(client, vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
        local highlight_augroup = vim.api.nvim_create_augroup("lsp-highlight", { clear = false })
        vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
          buffer = event.buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.document_highlight,
        })

        vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
          buffer = event.buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.clear_references,
        })

        vim.api.nvim_create_autocmd("LspDetach", {
          group = vim.api.nvim_create_augroup("lsp-detach", { clear = true }),
          callback = function(event2)
            vim.lsp.buf.clear_references()
            vim.api.nvim_clear_autocmds({ group = "lsp-highlight", buffer = event2.buf })
          end,
        })
      end
    end,
  })
end

return {
  {
    "neovim/nvim-lspconfig",
    dependencies = { "saghen/blink.cmp", "segoon/arcadia-lspconfig.nvim" },
    init = setup_lsp_attach,
    config = function()
      vim.api.nvim_create_user_command("LspCapabilities", check_lsp_capabilities, {
        desc = "Show LSP capabilities",
      })

      vim.lsp.config("yamake-lsp", {
        filetypes = { "yamake" },
        cmd = {
          "node",
          "/Users/mr-abramov/.local/bin/yamake-lsp/ya-make-lsp.js",
          "--stdio",
        },
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })

      vim.lsp.config("*", {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
      })
      require("arcadia-lspconfig").setup({
        servers = {
          ["ya-make-lsp"] = false,
        },
      })
      vim.lsp.enable(servers)
    end,
  },
}
