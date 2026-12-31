return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	-- This will provide type hinting with LuaLS
	---@module "conform"
	---@type conform.setupOpts
	opts = {
		formatters_by_ft = {
			lua = { "stylua" },
			-- Conform will run multiple formatters sequentially
			python = { "isort", "black" },
			-- You can customize some of the format options for the filetype (:help conform.format)
			rust = { "rustfmt", lsp_format = "fallback" },
			-- Conform will run the first available formatter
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
			-- Leave formatting of generated lock files to OpenTofu or Terraform.
			if vim.api.nvim_buf_get_name(bufnr):match("%.lock%.hcl$") then
				return
			end
			-- Disable with a global or buffer-local variable
			if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
				return
			end
			return { timeout_ms = 500 }
		end,
	},
	keys = {
		{
			"<leader>cc",
			function()
				require("conform").format({ async = true })
			end,
			mode = "",
			desc = "Format buffer",
		},
	},
	init = function()
		-- If you want the formatexpr, here is the place to set it
		vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

		-- function for toggle autoformat on save
		vim.api.nvim_create_user_command("FormatDisable", function(args)
			if args.bang then
				-- FormatDisable! will disable formatting just for this buffer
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
