return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		branch = "main",
		build = ":TSUpdate",
		opts = {
			ensure_installed = {
				"comment", -- used for TODO:, FIXME:, XXX: and NOTE:
				"bash",
				"make",
				"gitignore",
				"gitcommit",
				"yaml",
				"html",
				"css",
				"javascript",
				"dockerfile",
				"hcl",
				"terraform",
				"csv",
				"properties",
				"ini",
				"python",
				"regex",
				"json",
				"go",
				"gomod",
				"gosum",
				"editorconfig",
				"http",
				"toml",
				"sql",
				"promql",
				"nginx",
				"powershell",
			},
		},
		config = function(_, opts)
			local ts = require("nvim-treesitter")
			local language = vim.treesitter.language
			local installing = true
			ts.install(opts.ensure_installed):await(function()
				installing = false
			end)

			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true }),
				callback = function(event)
					local buf = event.buf
					local lang = language.get_lang(vim.bo[buf].filetype)
					if not lang then
						return
					end

					if language.add(lang) then
						vim.treesitter.start(buf, lang)
					elseif installing and vim.list_contains(opts.ensure_installed, lang) then
						return
					elseif require("nvim-treesitter.parsers")[lang] then
						vim.notify_once(
							("Treesitter: Parser missing. Run :TSInstall %s\nFor automatic installation, add '%s' to ensure_installed in lua/marco/plugins/treesitter.lua."):format(
								lang,
								lang
							),
							vim.log.levels.WARN
						)
					end
				end,
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-context",
		event = "BufRead",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		opts = {
			multiwindow = true,
		},
	},
}
