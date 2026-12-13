return {

  { -- Collection of various small independent plugins/modules
    "echasnovski/mini.nvim",
    config = function()
      -- Pickers
      require("mini.icons").setup()

      -- Better Around/Inside textobjects
      --
      -- Examples:
      --  - va)  - [V]isually select [A]round [)]paren
      --  - yinq - [Y]ank [I]nside [N]ext [']quote
      --  - ci'  - [C]hange [I]nside [']quote
      require("mini.ai").setup({ n_lines = 500 })

      -- Add/delete/replace surroundings (brackets, quotes, etc.)
      require("mini.surround").setup({
        mappings = {
          add = "ms", -- Add surrounding in Normal and Visual modes
          delete = "md", -- Delete surrounding
          replace = "mr", -- Replace surrounding
        },
      })

      -- require("mini.git").setup()
      -- require("mini.diff").setup()
    end,
  },
}
