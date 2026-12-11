-- Rust: rustaceanvim manages rust-analyzer (do NOT also enable rust_analyzer via mason-lspconfig)
-- Generic LSP keymaps (gd/gr/K/<leader>ca/<leader>rn/...) come from the LspAttach autocmd in lspconfig.lua
return {
	{
		"mrcjkb/rustaceanvim",
		lazy = false, -- the plugin is already lazy by filetype
		init = function()
			vim.g.rustaceanvim = {
				server = {
					on_attach = function(_, bufnr)
						local map = function(lhs, rhs, desc)
							vim.keymap.set("n", lhs, rhs, { buffer = bufnr, silent = true, desc = desc })
						end
						map("<leader>cr", function() vim.cmd.RustLsp("runnables") end, "Rust runnables")
						map("<leader>cE", function() vim.cmd.RustLsp("explainError") end, "Rust explain error")
						map("<leader>cm", function() vim.cmd.RustLsp("expandMacro") end, "Rust expand macro")
					end,
					default_settings = {
						["rust-analyzer"] = {
							cargo = { allFeatures = true },
							check = { command = "clippy" },
						},
					},
				},
			}
		end,
	},
	{
		"saecki/crates.nvim",
		event = { "BufRead Cargo.toml" },
		opts = {
			completion = { cmp = { enabled = true } },
		},
	},
}
