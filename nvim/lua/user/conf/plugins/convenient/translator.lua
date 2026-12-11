return {
	"uga-rosa/translate.nvim",
	cmd = { "Translate" },
	keys = {
		{ "<leader>ct", "<cmd>Translate zh -output=floating<CR>", mode = "n", silent = true, desc = "translate" },
		{ "<leader>ct", ":Translate zh -output=floating<CR>", mode = "v", silent = true, desc = "translate" },
	},
	opts = {
		default = {
			command = "google",
			output = "floating",
		},
	},
}
