---@type vim.lsp.Config
return {
  settings = {
    yaml = {
      disableDefaultProperties = true,
      format = {
        enable = true,
      },
      schemas = {
        ["/Users/mr-abramov/.config/helix/ck-scenario-jsonschema.patched.json"] = {
          "/**/arcadia/noc/ck/scenarios/noc/declarative/**/*.yml",
          "/**/arcadia/noc/ck/scenarios/noc/declarative/**/*.yaml",
        },
      },
    },
  },
}
