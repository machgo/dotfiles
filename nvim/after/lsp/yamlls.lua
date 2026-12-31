return {
	settings = {
		yaml = {
			schemaStore = { enable = true },
			schemas = {
				kubernetes = {
					"**/k8s/**/*.yaml",
					"**/k8s/**/*.yml",
					"**/kubernetes/**/*.yaml",
					"**/kubernetes/**/*.yml",
					"**/manifests/**/*.yaml",
					"**/manifests/**/*.yml",
					"**/*argocd*/*.yaml",
					"**/*argocd*/*.yml",
					"**/*argocd*/**/*.yaml",
					"**/*argocd*/**/*.yml",
				},
			},
		},
	},
}
