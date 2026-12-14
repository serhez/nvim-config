local M = {
	"Weissle/persistent-breakpoints.nvim",
	dependencies = { "mfussenegger/nvim-dap" },
	cond = not vim.g.started_by_firenvim and not vim.g.vscode,
}

function M.init()
	require("mappings").register({
		{
			"<leader>db",
			"<cmd>lua require('persistent-breakpoints.api').toggle_breakpoint()<cr>",
			desc = "Toggle breakpoint",
		},

		{ "<leader>dB", group = "Breakpoints" },
		{
			"<leader>dBd",
			"<cmd>lua require('persistent-breakpoints.api').clear_all_breakpoints()<cr>",
			desc = "Delete all",
		},
		{
			"<leader>dBc",
			"<cmd>lua require('persistent-breakpoints.api').set_conditional_breakpoint()<cr>",
			desc = "Set conditional breakpoint",
		},
	})
end

function M.config()
	require("persistent-breakpoints").setup({
		load_breakpoints_event = { "BufReadPost" },
	})
	require("persistent-breakpoints.api").load_breakpoints()
end

return M
