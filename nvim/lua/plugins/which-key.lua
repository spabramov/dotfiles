return { -- Useful plugin to show you pending keybinds.
	"folke/which-key.nvim",
	event = "VeryLazy", -- Sets the loading event to 'VimEnter'
	config = function() -- This is the function that runs, AFTER loading
		local which_key = require("which-key")
		which_key.setup({
			preset = "helix",
		})

		-- Document existing key chains
		which_key.add({
			{ "<leader>c", group = "[C]ode" },
			{ "<leader>c_", hidden = true },
			{ "<leader>g", group = "[G]oto" },
			{ "<leader>g_", hidden = true },
			{ "<leader>u", group = "[U]ser Interface" },
			{ "<leader>u_", hidden = true },
			{ "<leader>/", group = "Grep" },
			{ "<leader>/_", hidden = true },
			{ "<leader>и", hidden = true },
			{ "<leader>у", hidden = true },
			{ "<leader>н", hidden = true },
			{ "<leader>п", hidden = true },
			{ "<leader>э", hidden = true },
			{ "<leader>о", hidden = true },
			{ "<leader>в", hidden = true },
		})
	end,
}
