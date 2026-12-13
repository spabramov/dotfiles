return {
  "folke/snacks.nvim",
  dependencies = {
    { "echasnovski/mini.nvim", version = "*" },
  },
  priority = 1000,
  lazy = false,
  ---@type snacks.Config
  opts = {
    dim = { enabled = false },
    bigfile = { enabled = true },
    dashboard = { enabled = true },
    explorer = {
      enabled = false,
      follow_file = true,
      icons = { files = { enabled = true } },
      include = { ".git", ".env", ".gitlab-ci.yaml" },
    },
    indent = {
      enabled = true,
      animate = { enabled = false },
      scope = { enabled = false },
    },
    input = { enabled = true },
    notifier = {
      enabled = true,
      timeout = 3000,
    },
    picker = {
      enabled = true,
      formatters = {
        file = {
          truncate = 100,
        },
      },
      previewers = {
        diff = { native = true },
      },
    },
    quickfile = { enabled = true },
    rename = { enabled = true },
    scope = { enabled = false },
    scratch = { enabled = true },
    scroll = {
      enabled = true,
      filter = function(buf)
        return vim.bo[buf].filetype ~= "snacks_picker_preview"
          and vim.bo[buf].buftype ~= "terminal"
          and vim.g.snacks_scroll ~= false
          and vim.b[buf].snacks_scroll ~= false
      end,
      animate = {
        duration = { step = 10, total = 200 },
        easing = "outSine",
      },
    },
    statuscolumn = { enabled = false },
    terminal = { enabled = false },
    words = { enabled = true },
    zen = { enabled = false },
    styles = {
      notification = {
        wo = { wrap = true }, -- Wrap notifications
      },
      help = {
        border = "rounded",
      },
    },
  },
  keys = { -- Top Pickers & Explorer
    { "<leader><space>", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
    { "<leader>:", function() Snacks.picker.command_history() end, desc = "Command History" },
    { "<leader>?", function() Snacks.picker.keymaps() end, desc = "Keymaps" },

    { "<leader>b", function() Snacks.picker.buffers() end, desc = "Buffers" },
    { "<leader>и", function() Snacks.picker.buffers() end, desc = "Buffers" },

    { "<leader>f", function() Snacks.picker.files() end, desc = "Find Files" },
    { "<leader>у", function() Snacks.picker.files() end, desc = "Find Files" },

    { "<leader>j", function() Snacks.picker.jumps() end, desc = "Jumps" },
    { "<leader>н", function() Snacks.picker.jumps() end, desc = "Jumps" },

    { "<leader>d", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },
    { "<leader>п", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },

    { "<leader>D", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
    { "<leader>'", function() Snacks.picker.resume() end, desc = "Resume" },
    { "<leader>э", function() Snacks.picker.resume() end, desc = "Resume" },

    { "<leader>n", function() Snacks.picker.notifications() end, desc = "[N]otification" },
    { "<leader>о", function() Snacks.picker.notifications() end, desc = "[N]otification" },

    -- Grep
    { "<leader>/", function() Snacks.picker.grep() end, desc = "Grep" },
    { "<leader>gb", function() Snacks.picker.grep_buffers() end, desc = "Grep Open Buffers" },
    { "<leader>gw", function() Snacks.picker.grep_word() end, desc = "Visual selection or word", mode = { "n", "x" } },
    -- search
    { "<leader>gn", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, desc = "Find [N]eovim Config Files" },
    { '<leader>g"', function() Snacks.picker.registers() end, desc = "Registers" },
    { "<leader>g/", function() Snacks.picker.search_history() end, desc = "Search History" },
    { "<leader>ga", function() Snacks.picker.autocmds() end, desc = "Autocmds" },
    { "<leader>gc", function() Snacks.picker.command_history() end, desc = "Command History" },
    { "<leader>gC", function() Snacks.picker.commands() end, desc = "Commands" },
    { "<leader>gh", function() Snacks.picker.help() end, desc = "Help Pages" },
    { "<leader>gH", function() Snacks.picker.highlights() end, desc = "Highlights" },
    { "<leader>gi", function() Snacks.picker.icons() end, desc = "Icons" },
    { "<leader>gl", function() Snacks.picker.loclist() end, desc = "Location List" },
    { "<leader>gm", function() Snacks.picker.marks() end, desc = "Marks" },
    { "<leader>gM", function() Snacks.picker.man() end, desc = "Man Pages" },
    { "<leader>gq", function() Snacks.picker.qflist() end, desc = "Quickfix List" },
    { "<leader>gu", function() Snacks.picker.undo() end, desc = "Undo History" },
    { "<leader>g.", function() Snacks.scratch.select() end, desc = "Select Scratch Buffer" },
    -- LSP
    { "gd", function() Snacks.picker.lsp_definitions() end, desc = "Goto Definition" },
    { "gD", function() Snacks.picker.lsp_declarations() end, desc = "Goto Declaration" },
    { "gr", function() Snacks.picker.lsp_references() end, nowait = true, desc = "References" },
    { "gI", function() Snacks.picker.lsp_implementations() end, desc = "Goto Implementation" },
    { "gy", function() Snacks.picker.lsp_type_definitions() end, desc = "Goto T[y]pe Definition" },

    { "<leader>s", function() Snacks.picker.lsp_symbols() end, desc = "LSP Symbols" },
    { "<leader>в", function() Snacks.picker.lsp_symbols() end, desc = "LSP Symbols" },

    { "<leader>S", function() Snacks.picker.lsp_workspace_symbols() end, desc = "LSP Workspace Symbols" },
    -- UI
    { "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss All Notifications" },
    { "<leader>uC", function() Snacks.picker.colorschemes() end, desc = "Colorschemes" },
    -- Other
    { "<leader>.", function() Snacks.scratch() end, desc = "Toggle Scratch Buffer" },
    { "<leader>cR", function() Snacks.rename.rename_file() end, desc = "Rename File" },
    { "]]", function() Snacks.words.jump(vim.v.count1) end, desc = "Next Reference", mode = { "n", "t" } },
    { "[[", function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev Reference", mode = { "n", "t" } },
  },
  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      callback = function()
        -- Setup some globals for debugging (lazy-loaded)
        _G.dd = function(...) Snacks.debug.inspect(...) end
        _G.bt = function() Snacks.debug.backtrace() end
        vim.print = _G.dd -- Override print to use snacks for `:=` command

        -- Create some toggle mappings
        Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
        Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
        Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
        Snacks.toggle.diagnostics():map("<leader>ud")
        Snacks.toggle.line_number():map("<leader>ul")
        Snacks.toggle.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 }):map("<leader>uc")
        Snacks.toggle.treesitter():map("<leader>uT")
        Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>ub")
        Snacks.toggle.inlay_hints():map("<leader>uh")
        Snacks.toggle.indent():map("<leader>ui")
        Snacks.toggle.dim():map("<leader>uD")
      end,
    })
  end,
}
