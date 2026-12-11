if not vim.g.vscode then
	local target_path = vim.fn.expand("~/.undodir")
	if vim.fn.isdirectory(target_path) == 0 then
		vim.fn.mkdir(target_path, "p", 0700)
	end
	vim.opt.undodir = target_path
	vim.opt.undofile = true

	-- Neovim 0.12 built-in undotree (replaces simnalamburt/vim-mundo)
	pcall(vim.cmd, "packadd nvim.undotree")
end

return {}
