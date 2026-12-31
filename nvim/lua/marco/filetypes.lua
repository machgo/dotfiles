vim.filetype.add({
	pattern = {
		[".*/[Aa]nsible/.*%.ya?ml"] = "yaml.ansible",
		[".*/[^/]+%-ansible/.*%.ya?ml"] = "yaml.ansible",
		[".*/roles/[^/]+/tasks/.*%.ya?ml"] = "yaml.ansible",
		[".*/roles/[^/]+/handlers/.*%.ya?ml"] = "yaml.ansible",
		[".*/roles/[^/]+/defaults/.*%.ya?ml"] = "yaml.ansible",
		[".*/roles/[^/]+/vars/.*%.ya?ml"] = "yaml.ansible",
		[".*/playbooks/.*%.ya?ml"] = "yaml.ansible",
		[".*/group_vars/.*%.ya?ml"] = "yaml.ansible",
		[".*/host_vars/.*%.ya?ml"] = "yaml.ansible",
		[".*/playbook%.ya?ml"] = "yaml.ansible",
		[".*/site%.ya?ml"] = "yaml.ansible",

		[".*%.pkr%.hcl"] = { "hclpacker", { priority = 1 } },
		[".*%.hcl"] = "terraform",
	},
})

vim.treesitter.language.register("hcl", "hclpacker")
