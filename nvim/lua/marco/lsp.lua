vim.lsp.enable({ "yamlls", "ansiblels", "lua_ls", "marksman", "powershell_es", "terraformls", "pyright", "gopls" })

-- yaml for ansible files
vim.filetype.add({
	pattern = {
		[".*/.*playbook.*.ya?ml"] = "yaml.ansible",
		[".*/.*tasks.*/.*ya?ml"] = "yaml.ansible",
		[".*/.*group_vars.*/.*ya?ml"] = "yaml.ansible",
		[".*/.*host_vars.*/.*ya?ml"] = "yaml.ansible",
		[".*/local.ya?ml"] = "yaml.ansible",
		[".*-ansible/.*ya?ml"] = "yaml.ansible",
		[".*-ansible/**/.*ya?ml"] = "yaml.ansible",
		[".*Ansible/.*ya?ml"] = "yaml.ansible",
		[".*Ansible/**/.*ya?ml"] = "yaml.ansible",
		[".*pkr.hcl"] = "hclpacker",
		[".*.hcl"] = "terraform",
	},
})

-- treesitter for hcl
vim.treesitter.language.register("hcl", "hclpacker")
