-- Prettier inline LSP diagnostics (replaces Neovim's built-in virtual_text, which is disabled in lsp/lspconfig.lua)
return {
	"rachartier/tiny-inline-diagnostic.nvim",
	event = "VeryLazy",
	priority = 1000,
	config = function()
		require("tiny-inline-diagnostic").setup({
			preset = "modern",
			options = {
				-- show "pyright" / "ruff" etc. only when several sources report on the same line
				show_source = { enabled = true, if_many = true },
				-- long messages wrap instead of running off screen
				multilines = { enabled = true },
				-- show every diagnostic on the cursor line, not just the one under the cursor
				show_all_diags_on_cursorline = true,
			},
		})
		vim.diagnostic.config({ virtual_text = false })
	end,
}
