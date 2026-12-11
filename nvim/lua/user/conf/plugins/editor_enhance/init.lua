return {
	require("user.conf.plugins.editor_enhance.Comment"),
	require("user.conf.plugins.editor_enhance.copilot").claude_code,

	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = true,
		cond = not vim.g.vscode,
	},

	-- 可以查看文件的历史修改树
	require("user.conf.plugins.editor_enhance.undo"),

	-- Eazy Motion Everywhere
	require("user.conf.plugins.editor_enhance.hop"),

	{
		"sustech-data/wildfire.nvim",
		event = "VeryLazy",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		opts = {},
	},

	-- 更改包裹的内容
	require("user.conf.plugins.editor_enhance.vim-sandwich"),
}
