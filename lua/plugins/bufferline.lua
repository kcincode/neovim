vim.pack.add({
	{ src = "https://github.com/akinsho/bufferline.nvim" },
}, { confirm = false })

-- Loaded after catppuccin (see plugins/init.lua) so the highlights match the theme.
require("bufferline").setup({
	highlights = require("catppuccin.special.bufferline").get_theme(),
})
