-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
	callback = function()
		(vim.hl or vim.highlight).on_yank()
	end,
})

-- Treesitter highlighting (nvim-treesitter's main branch no longer starts it)
vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})

-- `vim.pack` plugin specs have no `build` field; run builds via PackChanged.
vim.api.nvim_create_autocmd("PackChanged", {
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if kind ~= "install" and kind ~= "update" then
			return
		end
		if name == "blink.cmp" then
			if not ev.data.active then
				vim.cmd.packadd("blink.cmp")
			end
			require("blink.cmp").build():wait(60000)
		end
	end,
})
