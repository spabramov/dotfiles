---@type LazySpec
return {
  "mikavilpas/yazi.nvim",
  version = "*", -- use the latest stable version
  event = "VeryLazy",
  init = function() vim.env.PATH = "/opt/homebrew/bin:" .. (vim.env.PATH or "") end,
  dependencies = {
    { "nvim-lua/plenary.nvim", lazy = true },
  },
  keys = {
    -- 👇 in this section, choose your own keymappings!
    { "<leader>e", "<cmd>Yazi<cr>", desc = "Open File [E]xplorer at current file" },
    { "<leader>E", "<cmd>Yazi cwd<cr>", desc = "Open File [E]xplorer in current working directory" },
  },
  ---@type YaziConfig | {}
  opts = {
    -- if you want to open yazi instead of netrw, see below for more info
    open_for_directories = false,
    keymaps = {
      show_help = "<f1>",
    },
  },
}
