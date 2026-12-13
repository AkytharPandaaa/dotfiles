return {
	"catgoose/nvim-colorizer.lua",
	name = "colorizer",
	event = "BufReadPre",
	config = function()
		require("colorizer").setup({
			options = {
				parsers = {
					names = { enable = false }, -- "Name" codes like Blue
					hex = {
						default = true, -- default value for unset format keys (see above)
						rgb = true, -- #RGB (3-digit)
						rgba = true, -- #RGBA (4-digit)
						rrggbb = true, -- #RRGGBB (6-digit)
						rrggbbaa = true, -- #RRGGBBAA (8-digit)
						hash_aarrggbb = true, -- #AARRGGBB (QML-style, alpha first)
						aarrggbb = true, -- 0xAARRGGBB
						no_hash = false, -- hex without '#' at word boundaries
					},
					rgb = { enable = true },
					hsl = { enable = true },
					css_color = { enable = false }, -- color() function (srgb, display-p3, a98-rgb, etc.)
					tailwind = {
						enable = false, -- parse Tailwind color names
						update_names = false, -- feed LSP colors back into name parser (requires both enable + lsp.enable)
						lsp = { -- accepts boolean, true is shortcut for { enable = true, disable_document_color = true }
							enable = false, -- use Tailwind LSP documentColor
							disable_document_color = true, -- auto-disable vim.lsp.document_color on attach
						},
					},
					xterm = { enable = true }, -- xterm 256-color codes (#xNN, \e[38;5;NNNm)
					xcolor = { enable = false }, -- LaTeX xcolor expressions (e.g. red!30)
				},
				display = {
					mode = { "background", "virtualtext" }, -- string or list: "background"|"foreground"|"underline"|"virtualtext"
					background = {
						bright_fg = "#000000", -- text color on bright backgrounds
						dark_fg = "#ffffff", -- text color on dark backgrounds
					},
					virtualtext = {
						char = "■", -- character used for virtualtext
						position = "eol", -- "eol"|"before"|"after"
						hl_mode = "foreground", -- "background"|"foreground"
					},
				},
			},
		})
	end,
}
