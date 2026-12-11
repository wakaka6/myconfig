return {
	"petertriho/nvim-scrollbar",
	config = function()
		local status_ok, sl = pcall(require, "scrollbar")
		if not status_ok then
			return
		end

		sl.setup({
			set_highlights = true,
			marks = {
				Search = {
					text = { "-", "=" },
					priority = 0,
					highlight = "Search",
				},
				Error = {
					text = { "-", "=" },
					priority = 1,
					highlight = "DiagnosticVirtualTextError",
				},
				Warn = {
					text = { "-", "=" },
					priority = 2,
					highlight = "DiagnosticVirtualTextWarn",
				},
				Info = {
					text = { "-", "=" },
					priority = 3,
					highlight = "DiagnosticVirtualTextInfo",
				},
				Hint = {
					text = { "-", "=" },
					priority = 4,
					highlight = "DiagnosticVirtualTextHint",
				},
				Misc = {
					text = { "-", "=" },
					priority = 5,
					highlight = "Normal",
				},
			},
			exclude = {
				buftypes = {
					terminal = true,
				},
				filetypes = {
					prompt = true,
					TelescopePrompt = true,
				},
			},
			providers = {
				diagnostic = true,
				search = true,
			},
			scrollbar = {
				visibility = "all",
				thumb = {
					text = " ",
					highlight = "CursorColumn",
					hide_if_all_visible = true,
				},
			},
		})
	end,
}
