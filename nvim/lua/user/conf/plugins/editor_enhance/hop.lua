-- Easy motion: folke/flash.nvim (replaces stale hop.nvim)
-- <leader>w : label every word start (like :HopWord)
-- <leader>/ : type a pattern, then pick a label (like :HopPattern)
return {
	"folke/flash.nvim",
	event = "VeryLazy",
	opts = {
		search = {
			multi_window = true, -- hop: multi_windows = true
			mode = "exact", -- hop: case_insensitive = false
		},
		modes = {
			-- keep native f/F/t/T and / behaviour untouched
			char = { enabled = false },
			search = { enabled = false },
		},
	},
	keys = {
		{
			"<leader>w",
			function()
				require("flash").jump({
					pattern = [[\<\w]],
					search = { mode = "search", max_length = 0 },
					label = { after = { 0, 0 } },
				})
			end,
			mode = { "n", "x", "o" },
			desc = "Easy motion by word",
		},
		{
			"<leader>/",
			function()
				require("flash").jump()
			end,
			mode = { "n", "x", "o" },
			desc = "Easy motion by pattern search",
		},
	},
}
