local map = vim.keymap.set

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Command-line aliases for typing common Ex commands in the Russian matrix layout.
local function cabbrev(from, to)
  vim.cmd(
    ("cnoreabbrev <expr> %s getcmdtype() ==# ':' && getcmdline() ==# %s ? %s : %s"):format(
      from,
      vim.fn.string(from),
      vim.fn.string(to),
      vim.fn.string(from)
    )
  )
end

for cyrillic, english in pairs({
  ["й"] = "q",
  ["йф"] = "qa",
  ["йфгг"] = "qall",
  ["йшда"] = "quit",
  ["ц"] = "w",
  ["цй"] = "wq",
  ["цйф"] = "wqa",
  ["цйфгг"] = "wqall",
  ["цыдал"] = "write",
  ["ч"] = "x",
  ["чф"] = "xa",
  ["л"] = "e",
  ["лпда"] = "edit",
  ["вкгда"] = "split",
  ["мвкгда"] = "vsplit",
  ["афио"] = "tabn",
  ["афиолц"] = "tabnew",
  ["ио"] = "bn",
  ["иолчая"] = "bnext",
  ["ик"] = "bp",
  ["икылм"] = "bprev",
  ["ип"] = "bd",
  ["иплглал"] = "bdelete",
  ["ожр"] = "noh",
  ["ожргвлфыср"] = "nohlsearch",
  ["жогщ"] = "only",
  ["сгжвл"] = "close",
  ["сжкло"] = "copen",
  ["ссгжвл"] = "cclose",
  ["р"] = "h",
  ["рлгк"] = "help",
  ["ьфтл"] = "make",
  ["еылк"] = "grep",
  ["алыь"] = "term",
  ["алыьдофг"] = "terminal",
  ["вж"] = "so",
  ["вжшысл"] = "source",
  ["гв"] = "ls",
  ["ишуулыв"] = "buffers",
  ["вла"] = "set",
}) do
  cabbrev(cyrillic, english)
end

-- Diagnostic keymaps
map("n", "|d", vim.diagnostic.open_float, { desc = "Show diagnostic [E]rror messages" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
map("n", "<C-h>", "<cmd>wincmd h<cr>", { desc = "Move focus to the left window" })
map("n", "<C-Left>", "<cmd>wincmd h<cr>", { desc = "Move focus to the left window" })
map("n", "<C-l>", "<cmd>wincmd l<cr>", { desc = "Move focus to the right window" })
map("n", "<C-Right>", "<cmd>wincmd l<cr>", { desc = "Move focus to the right window" })
map("n", "<C-j>", "<cmd>wincmd j<cr>", { desc = "Move focus to the lower window" })
map("n", "<C-Down>", "<cmd>wincmd j<cr>", { desc = "Move focus to the lower window" })
map("n", "<C-k>", "<cmd>wincmd k<cr>", { desc = "Move focus to the upper window" })
map("n", "<C-Up>", "<cmd>wincmd k<cr>", { desc = "Move focus to the upper window" })

map("n", "]t", "<cmd>tabnext<CR>", { desc = "Move focus to the next [T]ab" })
map("n", "[t", "<cmd>tabprevious<CR>", { desc = "Move focus to the previous [T]ab" })
map("n", "]b", "<cmd>bnext<CR>", { desc = "Go to the next [B]uffer" })
map("n", "[b", "<cmd>bprevious<CR>", { desc = "Go to the previous [B]uffer" })
map("n", "]c", "<cmd>cnext<CR>", { desc = "Go to the next qui[C]k fix" })
map("n", "[c", "<cmd>cprevious<CR>", { desc = "Go to the previous qui[C]k fix" })

map("n", "<C-d>", "<C-d>zz", { desc = "Center screen when scrolling down" })
map("n", "<C-u>", "<C-u>zz", { desc = "Center screen when scrolling up" })
map("n", "G", "Gzz", { desc = "center screen after Goto End" })

map("n", "<M-j>", ":move .+1<cr>==", { desc = "Move line down" })
map("n", "<M-down>", ":move .+1<cr>==", { desc = "Move line down" })
map("v", "<M-j>", ":'<,'>move '>+1<cr>gv=gv", { desc = "Move block down" })
map("v", "<M-down>", ":'<,'>move '>+1<cr>gv=gv", { desc = "Move block down" })

map("n", "<M-k>", ":move .-2<cr>==", { desc = "Move up" })
map("n", "<M-up>", ":move .-2<cr>==", { desc = "Move up" })
map("v", "<M-k>", ":'<,'>move '<-2<cr>gv=gv", { desc = "Move up block" })
map("v", "<M-up>", ":'<,'>move '<-2<cr>gv=gv", { desc = "Move up block" })

-- helix keybinds
map("n", "ga", "<C-6>", { desc = "[G]o to last [A]lternate buffer" })
map("n", "еф", "<C-6>", { desc = "[G]o to last [A]lternate buffer" })

-- better indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Select all
map("n", "<M-a>", "ggVG")
