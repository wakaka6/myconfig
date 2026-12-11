return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			local ts = require("nvim-treesitter")
			ts.setup({})

			local ensure_installed = {
				"c",
				"cpp",
				"go",
				"python",
				"lua",
				"markdown",
				"rust",
				"toml",
			}
			local installed = {}
			for _, lang in ipairs(ts.get_installed()) do
				installed[lang] = true
			end
			local to_install = {}
			for _, lang in ipairs(ensure_installed) do
				if not installed[lang] then
					table.insert(to_install, lang)
				end
			end
			if #to_install > 0 then
				ts.install(to_install)
			end

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("UserTreesitterHighlight", { clear = true }),
				callback = function(args)
					local buf = args.buf
					if vim.bo[buf].filetype == "vim" then
						return
					end
					local max_filesize = 100 * 1024 -- 100 KB
					local ok, stats = pcall((vim.uv or vim.loop).fs_stat, vim.api.nvim_buf_get_name(buf))
					if ok and stats and stats.size > max_filesize then
						return
					end
					pcall(vim.treesitter.start, buf)
				end,
			})
		end,
	},
	{
		"windwp/nvim-ts-autotag",
		event = { "BufReadPre", "BufNewFile" },
		opts = {},
	},
}
