return {
	"salkin-mada/openscad.nvim",
	dependencies = {
		"ibhagwan/fzf-lua",
		"L3MON4D3/LuaSnip", -- optional
	},
	config = function()
		vim.g.openscad_load_snippets = true
		require("openscad")

		local keymap = vim.keymap -- for conciseness

		keymap.set(
			"n",
			"<leader>oi",
			":w<cr> :call system('/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD ' . expand('%:p') . ' 2> /dev/null &')<cr>",
			{ desc = "Renders current file in OpenSCAD [MacOS]" }
		)
		keymap.set(
			"n",
			"<leader>ol",
			":w<cr> :call system('openscad ' . expand('%:p') . ' 2> /dev/null &')<cr>",
			{ desc = "Renders current file in OpenSCAD [Linux]" }
		)
	end,
}
