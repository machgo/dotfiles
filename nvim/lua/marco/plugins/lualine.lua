local autoformat = require("marco.autoformat")

return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	opts = {
		options = {
			icons_enabled = true,
			theme = "auto",
		},
		sections = {
			lualine_a = { "mode" },
			lualine_b = { "branch", "diff", "diagnostics" },
			lualine_c = {
				{
					"buffers",
					mode = 0,
				},
			},
			lualine_x = {
				function()
					return autoformat(0) and "" or "Fmt off"
				end,
				"encoding",
				"fileformat",
				"filetype",
				"lsp_status",
			},
			lualine_y = { "progress" },
			lualine_z = { "location" },
		},
	},
}
