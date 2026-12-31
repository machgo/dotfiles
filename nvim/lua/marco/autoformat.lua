-- Shared by Conform and Lualine without loading Conform at startup.
return function(bufnr)
	if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
		return false
	end
	-- Leave formatting of generated lock files to OpenTofu or Terraform.
	return not vim.api.nvim_buf_get_name(bufnr):match("%.lock%.hcl$")
end
