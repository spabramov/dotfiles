local cwd = vim.fn.getcwd()
local root = vim.fs.root(cwd, { "a.yaml", "composer.json", ".git" }) or cwd

---@type vim.lsp.Config
return {

  root_dir = function(_, on_dir) on_dir(root) end,

  workspace_required = true,

  settings = {
    intelephense = {
      environment = {
        includePaths = {
          vim.fs.joinpath(root, "..", "racktables", "racktables", "wwwroot"),
          vim.fs.joinpath(root, "..", "racktables", "rt-yandex", "plugins"),
        },
      },
    },
  },
}
