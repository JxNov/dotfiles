return {
	"rmagatti/auto-session",
	lazy = false,
	keys = {
		{ "<leader>wo", "<cmd>AutoSession search<CR>", desc = "Open session" },
		{ "<leader>ws", "<cmd>AutoSession save<CR>", desc = "Save session" },
		{ "<leader>wd", "<cmd>AutoSession delete<CR>", desc = "Delete session" },
		{ "<leader>wa", "<cmd>AutoSession toggle<CR>", desc = "Toggle autosave" },
	},

	opts = {
		auto_restore = false,
		session_lens = {
			picker = nil,
			mappings = {
				delete_session = { { "i", "n" }, "<C-d>" },
				alternate_session = { { "i", "n" }, "<C-s>" },
				copy_session = { { "i", "n" }, "<C-y>" },
			},
			picker_opts = {
				layout_strategy = "flex",
				layout_config = {
					width = 0.8,
					height = 0.8,
					prompt_position = "bottom",
				},
				prompt_prefix = " ",
				selection_caret = "➤ ",
				entry_prefix = "  ",
				initial_mode = "insert",
				sorting_strategy = "ascending",
        prompt_title = "Sessions",
        results_title = "Available Sessions",
        preview_title = "Session Preview",
				borderchars = {
					prompt = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
					results = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
					preview = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
				},
			},

			load_on_setup = true,
		},
	},
}
