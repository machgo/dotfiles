return {
	settings = {
		yaml = {
			schemaStore = { enable = true },
			kubernetesCRDStore = { enable = true },
			schemas = {
				["https://www.schemastore.org/prometheus.json"] = {
					"**/prometheus-configs/int/*/config.yml",
					"**/prometheus-configs/int/*/config.yaml",
					"**/prometheus-configs/prod/*/config.yml",
					"**/prometheus-configs/prod/*/config.yaml",
				},
				["https://www.schemastore.org/prometheus.rules.json"] = {
					"**/prometheus-configs/rules.yml",
					"**/prometheus-configs/rules.yaml",
					"**/prometheus-configs/**/rules.yml",
					"**/prometheus-configs/**/rules.yaml",
				},
				["https://www.schemastore.org/prometheus-alertmanager.json"] = {
					"**/prometheus-configs/alertmanager_*/default/config.yml",
					"**/prometheus-configs/alertmanager_*/default/config.yaml",
				},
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
