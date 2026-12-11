vim.pack.add({
	{ src = "https://github.com/stevearc/conform.nvim" },
}, { confirm = false })
require("conform").setup({
	formatters_by_ft = {
		sh = { "shfmt" },
		lua = { "stylua" },
		python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
		javascript = { "oxfmt" },
		typescript = { "oxfmt" },
		javascriptreact = { "oxfmt" },
		typescriptreact = { "oxfmt" },
		json = { "oxfmt" },
		jsonc = { "oxfmt" },
		css = { "oxfmt" },
		htmldjango = { "djangofmt" },
		xml = { "prettier" },
		go = { "gofmt" },
	},
	formatters = {
		djangofmt = {
			command = "djangofmt",
			args = { "--stdin-filename", "$FILENAME" },
			stdin = true,
		},
	},
})
vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*",
	callback = function(args)
		require("conform").format({ bufnr = args.buf })
	end,
})
vim.keymap.set({ "n", "v" }, "<leader>cf", function()
	require("conform").format({ async = true })
end, { desc = "Format Buffer" })
