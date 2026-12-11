return {
	{
		-- Browser preview (pure Lua, no Node). Successor of iamcco/markdown-preview.nvim usage here.
		"selimacerbas/mdkite.nvim",
		dependencies = { "selimacerbas/kitehost.nvim" },
		cmd = { "MdKite" },
		ft = { "markdown" },
		config = function()
			require("mdkite").setup({
				port = 0,
				open_browser = true,
				default_theme = "dark",
				scroll_sync = true,
			})
			-- keep the old habit: <C-p> toggles preview in markdown buffers
			local function map_toggle(buf)
				vim.keymap.set("n", "<C-p>", "<cmd>MdKite toggle<CR>", { buffer = buf, silent = true, desc = "Markdown preview toggle" })
			end
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("UserMdKite", { clear = true }),
				pattern = "markdown",
				callback = function(args)
					map_toggle(args.buf)
				end,
			})
			if vim.bo.filetype == "markdown" then
				map_toggle(0)
			end
		end,
	},
	-- {
	-- 	"ferrine/md-img-paste.vim",
	-- 	init = function()
	-- 		vim.cmd([[
	--            let g:mdip_imgdir = 'img'
	--
	--            if &filetype == 'tex'
	--                let g:mdip_imgdir = 'img'
	--            endif
	--
	--            if &filetype == 'markdown'
	--                let g:mdip_imgdir = '.img'
	--            endif
	--
	--            " let g:mdip_imgname = 'image'
	--
	--            function! g:MyMarkdownPasteImage(relpath)
	--            execute "normal! i<div align=center> <img src=\"" . a:relpath . "\" width = 80%/> </div>\n"
	--            let ipos = getcurpos()
	--            execute "normal! a<center>" . g:mdip_tmpname[0:] . "</center>"
	--            call setpos('.', ipos)
	--            execute "normal! f>lvt<\<C-g>"
	--            endfunction
	--
	--            function! g:MyLatexPasteImage(relpath)
	--            execute "normal! i\\includegraphics[width=0.8\\textwidth]{" . a:relpath . "}\n\\caption{I"
	--            let ipos = getcurpos()
	--            execute "normal! a" . "mage}"
	--            call setpos('.', ipos)
	--            execute "normal! ve\<C-g>"
	--            endfunction
	--
	--            autocmd FileType markdown let g:PasteImageFunction = 'g:MyMarkdownPasteImage'
	--            autocmd FileType tex let g:PasteImageFunction = 'g:MyLatexPasteImage'
	--                ]])
	-- 		vim.cmd(
	-- 			[[autocmd FileType markdown,tex nmap <buffer><silent> <leader>p :call mdip#MarkdownClipboardImage()<CR>]]
	-- 		)
	-- 	end,
	-- 	ft = { "markdown", "md", "tex" },
	-- },
	{
		"HakonHarnes/img-clip.nvim",
		event = "VeryLazy",
		opts = {
			default = {
				dir_path = function()
					if vim.bo.filetype == "markdown" then
						return ".img"
					end
					return "img"
				end,
				relative_to_current_file = true,
				use_absolute_path = false, -- set ture if runnging on Windows

				-- base64 options
				max_base64_size = 10,
				embed_image_as_base64 = false,
				prompt_for_file_name = false,
				drag_and_drop = {
					enabled = false,
				},
			},

			filetypes = {
				markdown = {
					url_encode_path = true,
					template = [[<div align=center> <img src="$FILE_PATH" width = 80%/> </div>
<center>$FILE_NAME_NO_EXT</center>
$CURSOR]],
					download_images = false,
				},
				tex = {
					url_encode_path = true,
					template = [[\includegraphics[width=0.8\textwidth]{$FILE_PATH}
\caption{$FILE_NAME_NO_EXT}
$CURSOR]],
				},
			},
		},
		keys = {
			{
				"<leader>p",
				function()
					local clipboard = require("img-clip.clipboard")
					if not clipboard.content_is_image() then
						vim.notify("Clipboard does not contain an image.", vim.log.levels.WARN)
						return
					end
					require("img-clip.paste").paste_image_from_clipboard()
				end,
				desc = "Paste image from system clipboard",
			},
		},
	},
}
