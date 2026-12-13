return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      theme = "gruvbox",
      component_separators = { left = "│", right = "│" },
      section_separators = { left = "", right = "" },
    },
    sections = {
      lualine_a = { { "mode", fmt = function(mode) return mode:sub(1, 3) end } },
      lualine_b = {
        "branch",
        {
          "diff",
          source = function()
            local signs = vim.b.gitsigns_status_dict
            if not signs then
              return
            end
            return { added = signs.added, modified = signs.changed, removed = signs.removed }
          end,
        },
        { "diagnostics", symbols = { error = "E:", warn = "W:", info = "I:", hint = "H:" } },
      },
      lualine_c = { { "filename", path = 1 } },
      lualine_x = {
        {
          function()
            local count = #vim.lsp.get_clients({ bufnr = 0 })
            return count > 0 and ("LSP " .. count) or ""
          end,
        },
        "filetype",
        { "encoding", cond = function() return vim.bo.fileencoding ~= "" and vim.bo.fileencoding ~= "utf-8" end },
        { "fileformat", cond = function() return vim.bo.fileformat ~= "unix" end },
      },
      lualine_y = { "progress" },
      lualine_z = { "searchcount", "location" },
    },
    inactive_sections = {
      lualine_c = { { "filename", path = 1 } },
    },
  },
}
