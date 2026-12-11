vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
}, { confirm = false })
require("nvim-treesitter").install({
	"python",
	"lua",
	"javascript",
	"typescript",
	"html",
	"htmldjango",
	"css",
})
