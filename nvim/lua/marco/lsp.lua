vim.lsp.enable({ "yamlls", "ansiblels", "lua_ls", "marksman", "powershell_es", "tofu_ls", "tflint", "pyright", "gopls" })

vim.diagnostic.config({
	severity_sort = true,
	virtual_lines = { current_line = true },
	float = {
		border = "rounded",
		source = true,
	},
})
