---@type LazySpec
return {
  "lewis6991/gitsigns.nvim",
  event = "BufEnter",
  keys = {
    { "]g", function() package.loaded.gitsigns.next_hunk() end, desc = "Next [G]it hunk" },
    { "[g", function() package.loaded.gitsigns.prev_hunk() end, desc = "Previous [G]it hunk" },
    { "|g", function() package.loaded.gitsigns.preview_hunk_inline() end, desc = "Preview [G]it hunk inline" },
  },
}
