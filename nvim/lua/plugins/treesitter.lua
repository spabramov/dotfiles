local parsers = {
	"bash",
	"c",
	"css",
	"dockerfile",
	"go",
	"gomod",
	"gosum",
	"html",
	"javascript",
	"json",
	"latex",
	"lua",
	"markdown",
	"markdown_inline",
	"python",
	"query",
	"regex",
	"rust",
	"scss",
	"svelte",
	"toml",
	"tsx",
	"typst",
	"vim",
	"vimdoc",
	"vue",
	"yaml",
}

local filetypes = vim.list_extend(vim.deepcopy(parsers), { "jsonc" })

return {
	{
		"nvim-treesitter/nvim-treesitter",
		dependencies = {
			{ "folke/ts-comments.nvim", opts = {} },
		},
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			vim.treesitter.language.register("json", "jsonc")

			require("nvim-treesitter").setup()
			require("nvim-treesitter").install(parsers)

			vim.api.nvim_create_autocmd("FileType", {
				pattern = filetypes,
				callback = function(ev)
					vim.treesitter.start(ev.buf)
				end,
			})
		end,
	},
}
