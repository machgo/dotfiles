vim.filetype.add({
	-- Keep even empty .tf files on the terraform filetype for both tofu-ls and TFLint.
	-- Register OpenTofu extensions explicitly so tofu-ls and Conform recognize them.
	extension = {
		tf = "terraform",
		tofu = "opentofu",
		tofuvars = "opentofu-vars",
	},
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
	},
})

-- Packer and OpenTofu filetypes reuse the HCL and Terraform parsers.
-- TFLint runs as a language server and needs no Treesitter registration.
vim.treesitter.language.register("hcl", "hclpacker")
vim.treesitter.language.register("terraform", { "opentofu", "opentofu-vars" })
