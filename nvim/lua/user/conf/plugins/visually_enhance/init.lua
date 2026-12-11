if vim.g.vscode then
	return {}
end
return {
	require("user.conf.plugins.visually_enhance.indent").hlchunk,
	-- Modern UI (replaces archived dressing.nvim and legacy goyo.vim/limelight.vim)
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			input = { enabled = true },
			zen = { enabled = true },
		},
		config = function(_, opts)
			local snacks = require("snacks")
			snacks.setup(opts)
			vim.api.nvim_create_user_command("Goyo", function()
				snacks.zen()
			end, { desc = "Toggle Zen Mode (Goyo compatibility)" })
		end,
	},

	-- Highlight the symbol and its references when holding the cursor.
	require("user.conf.plugins.visually_enhance.vim-illuminate"),

	-- show color #ffffff
	require("user.conf.plugins.visually_enhance.nvim-colorizer"),

	require("user.conf.plugins.visually_enhance.nvim-scrollbar"),
	require("user.conf.plugins.visually_enhance.nvim-hlslens"),
	{ "lukas-reineke/virt-column.nvim", opts = {} },

	-- inline LSP diagnostics
	require("user.conf.plugins.visually_enhance.tiny-inline-diagnostic"),
}
