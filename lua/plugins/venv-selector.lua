vim.pack.add({
	{
		src = "https://github.com/linux-cultist/venv-selector.nvim",
	},
}, { confirm = false })

require("venv-selector").setup({
	options = {},
	search = {},
})
vim.keymap.set("n", ",v", "<cmd>VenvSelect<cr>", { desc = "Select Python venv" })
