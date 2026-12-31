return {
	"nvim-telescope/telescope.nvim",
	cmd = "Telescope",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"debugloop/telescope-undo.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	},
	keys = {
		{ "<leader>bb", "<cmd>Telescope buffers sort_mru=true sort_lastused=true<cr>", desc = "Find buffers" },
		{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
		{ "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
		{ "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Find recent files" },
		{ "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Find document symbols" },
		{ "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Find diagnostics" },
		{ "<leader>fc", "<cmd>Telescope git_commits<cr>", desc = "Find Git commits" },
		{ "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Find keymaps" },
		{ "<leader>fu", "<cmd>Telescope undo<cr>", desc = "Browse undo history" },
		{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Find help tags" },
	},
	config = function()
		local telescope = require("telescope")
		telescope.setup({})
		telescope.load_extension("undo")
		if not pcall(telescope.load_extension, "fzf") then
			vim.notify("Telescope: Native sorter unavailable. Run :Lazy build telescope-fzf-native.nvim", vim.log.levels.WARN)
		end
	end,
}
