return { -- Autoformat
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>cf",
      function() require("conform").format({ async = true, lsp_fallback = true }) end,
      mode = "",
      desc = "[F]ormat buffer",
    },
  },
  opts = {
    notify_on_error = true,
    format_on_save = function(bufnr)
      local autoformat_filetypes = { go = true, python = true, rust = true, lua = true }
      if not autoformat_filetypes[vim.bo[bufnr].filetype] then
        return nil
      end

      local disable_fallback = { c = true, cpp = true }
      return {
        timeout_ms = 500,
        lsp_fallback = not disable_fallback[vim.bo[bufnr].filetype],
      }
    end,
    formatters = {
      yastyle = {
        command = "/usr/local/bin/ya",
        args = {
          "style",
          "--yamake",
          "--stdin-filename",
          "$FILENAME",
        },
      },
    },
    formatters_by_ft = {
      lua = { "stylua" },
      -- Conform can also run multiple formatters sequentially
      python = function(bufnr)
        if require("conform").get_formatter_info("ruff_format", bufnr).available then
          return { "ruff_organize_imports", "ruff_format" }
        elseif require("conform").get_formatter_info("black", bufnr).available then
          return { "isort", "black" }
        else
          return {}
        end
      end,

      -- python = { { 'isort' }, { 'black' } },
      rust = { "rustfmt" },
      toml = { "taplo" },
      yamake = { "yastyle" },
      yaml = { "yamlfmt" },
      --
      -- You can use a sub-list to tell conform to run *until* a formatter
      -- is found.
      -- javascript = { { "prettierd", "prettier" } },
    },
  },
}
