local autoformat = require("marco.autoformat")

return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	---@module "conform"
	---@type conform.setupOpts
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			python = { "isort", "black" },
			rust = { "rustfmt" },
			go = { "goimports", "gofmt", stop_after_first = true },
			javascript = { "prettierd", "prettier", stop_after_first = true },
			yaml = { lsp_format = "prefer" },
			["yaml.ansible"] = { lsp_format = "prefer" },
			json = { "prettier" },
			terraform = { "tofu_fmt" },
			["terraform-vars"] = { "tofu_fmt" },
			opentofu = { "tofu_fmt" },
			["opentofu-vars"] = { "tofu_fmt" },
			hcl = { "hcl" },
			markdown = { "prettier" },
			css = { "prettier" },
			html = { "prettier" },
			typescript = { "prettier" },
			ps1 = { lsp_format = "prefer" },
			hclpacker = { "packer_fmt" },
		},

		default_format_opts = {
			lsp_format = "fallback",
		},
		format_on_save = function(bufnr)
			if autoformat(bufnr) then
				return { bufnr = bufnr, timeout_ms = 1000 }
			end
		end,
	},
	keys = {
		{
			"<leader>cc",
			function()
				require("conform").format({ async = true })
			end,
			mode = { "n", "x" },
			desc = "Format buffer or selection",
		},
	},
	init = function()
		vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

		vim.api.nvim_create_user_command("FormatDisable", function(args)
			if args.bang then
				vim.b.disable_autoformat = true
			else
				vim.g.disable_autoformat = true
			end
		end, {
			desc = "Disable autoformat-on-save",
			bang = true,
		})
		vim.api.nvim_create_user_command("FormatEnable", function()
			vim.b.disable_autoformat = false
			vim.g.disable_autoformat = false
		end, {
			desc = "Re-enable autoformat-on-save",
		})
	end,
}
