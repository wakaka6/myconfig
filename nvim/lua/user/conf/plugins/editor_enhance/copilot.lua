local M = {}
M.lua = {
	{
		"zbirenbaum/copilot.lua",
		build = ":Copilot auth",
		cond = not vim.g.vscode,
		config = function()
			require("copilot").setup({
				suggestion = { enabled = false },
				panel = { enabled = false },
				filetypes = {
					-- markdown = true,
					-- help = true,
					["*"] = true,
				},
			})
			vim.api.nvim_set_keymap("n", "<leader>co", "<cmd>Copilot<CR>", { silent = true })
			vim.api.nvim_set_keymap("n", "<leader>ce", "<cmd>Copilot enable<CR>", { silent = true })
			vim.api.nvim_set_keymap("n", "<leader>cx", "<cmd>Copilot disable<CR>", { silent = true })
		end,
	},
	{
		"zbirenbaum/copilot-cmp",
		cond = not vim.g.vscode,
		dependencies = { "zbirenbaum/copilot.lua" },
		config = function()
			require("copilot_cmp").setup()
		end,
	},
	{
		"AndreM222/copilot-lualine",
		cond = not vim.g.vscode,
		dependencies = { "zbirenbaum/copilot.lua" },
	},
}

M.claude_code = {
	{
		"coder/claudecode.nvim",
		dependencies = { "folke/snacks.nvim" },
		config = true,
		keys = {
			{ "<leader>a", nil, desc = "AI/Claude Code" },
			{ "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
			{ "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
			{ "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
			{ "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
			{ "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
			{ "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
			{ "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
			{
				"<leader>as",
				"<cmd>ClaudeCodeTreeAdd<cr>",
				desc = "Add file",
				ft = { "NvimTree", "neo-tree", "oil", "minifiles" },
			},
			-- Diff management
			{ "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
			{ "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
		},
	},
	-- Copilot disabled for now; uncomment to re-enable (also the cmp source in lsp/autocomplete.lua and the lualine component in theme/lualine.lua)
	-- M.lua,
}

return M
