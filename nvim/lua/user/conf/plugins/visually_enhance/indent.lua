local M = {}
M.hlchunk = {
	"shellRaining/hlchunk.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	event = "VeryLazy",
	config = function()
		local cb = function()
			return "#F1FA8C"
		end
		-- vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, { pattern = "*", command = "EnableHL" })

		-- exclude some filetypes
		local default_exclude_ft = require("hlchunk.utils.filetype").exclude_filetypes
		local exclude_ft = {
			translator = true,
			dashboard = true,
		}
		for k, v in pairs(default_exclude_ft) do
			exclude_ft[k] = v
		end

		require("hlchunk").setup({
			chunk = {
				enable = true,
				use_treesitter = true,
				style = {
					{ fg = cb },
				},
			},
			indent = {
				chars = { "│", "¦", "┆", "┊" },
				use_treesitter = false,
				style = {
					{ fg = "#6272a4" },
				},
				exclude_filetype = exclude_ft,
			},
			blank = {
				enable = false,
			},
			line_num = {
				use_treesitter = true,
				style = {
					{ fg = cb },
				},
			},
		})
	end,
}

return M
