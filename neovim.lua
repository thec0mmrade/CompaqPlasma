return {
	{
		"rktjmp/lush.nvim",
		lazy = false,
		priority = 1000,
	},
	{
		"LazyVim/LazyVim",
		opts = {
			colorscheme = "compaq-plasma",
		},
	},
	{
		"compaq-plasma",
		dir = vim.fn.stdpath("config") .. "/lua/compaq-plasma",
		lazy = false,
		priority = 1000,
		config = function()
			-- Define the Compaq Plasma color scheme
			vim.cmd([[
				hi clear
				if exists("syntax_on")
					syntax reset
				endif
				let g:colors_name = "compaq-plasma"

				" Base colors
				hi Normal guifg=#ff6b47 guibg=#1a0a08 gui=NONE
				hi NormalFloat guifg=#ff6b47 guibg=#1a0a08 gui=NONE
				hi Comment guifg=#992611 gui=italic
				hi Constant guifg=#ff8566 gui=NONE
				hi String guifg=#ff8566 gui=NONE
				hi Character guifg=#ff8566 gui=NONE
				hi Number guifg=#ff8566 gui=NONE
				hi Boolean guifg=#ff4422 gui=NONE
				hi Float guifg=#ff8566 gui=NONE
				hi Identifier guifg=#ff6b47 gui=NONE
				hi Function guifg=#ff4422 gui=NONE
				hi Statement guifg=#ff4422 gui=NONE
				hi Conditional guifg=#ff4422 gui=NONE
				hi Repeat guifg=#ff4422 gui=NONE
				hi Label guifg=#ff4422 gui=NONE
				hi Operator guifg=#ff6b47 gui=NONE
				hi Keyword guifg=#ff4422 gui=NONE
				hi Exception guifg=#ff4422 gui=NONE
				hi PreProc guifg=#cc3319 gui=NONE
				hi Include guifg=#ff6b47 gui=NONE
				hi Define guifg=#ff4422 gui=NONE
				hi Macro guifg=#ff4422 gui=NONE
				hi PreCondit guifg=#cc3319 gui=NONE
				hi Type guifg=#ff6b47 gui=NONE
				hi StorageClass guifg=#ff6b47 gui=NONE
				hi Structure guifg=#ff6b47 gui=NONE
				hi Typedef guifg=#ff6b47 gui=NONE
				hi Special guifg=#ff8566 gui=NONE
				hi SpecialChar guifg=#ff8566 gui=NONE
				hi Tag guifg=#ff4422 gui=NONE
				hi Delimiter guifg=#ff6b47 gui=NONE
				hi SpecialComment guifg=#cc3319 gui=italic
				hi Debug guifg=#ff4422 gui=NONE

				" UI
				hi Cursor guifg=#1a0a08 guibg=#ff8566 gui=NONE
				hi CursorLine guibg=#992611 gui=NONE
				hi CursorColumn guibg=#992611 gui=NONE
				hi LineNr guifg=#992611 guibg=#1a0a08 gui=NONE
				hi CursorLineNr guifg=#ff8566 guibg=#992611 gui=NONE
				hi Visual guifg=#1a0a08 guibg=#ff6b47 gui=NONE
				hi VisualNOS guifg=#1a0a08 guibg=#ff6b47 gui=NONE
				hi Search guifg=#1a0a08 guibg=#ff8566 gui=NONE
				hi IncSearch guifg=#1a0a08 guibg=#ff4422 gui=NONE
				hi StatusLine guifg=#ff6b47 guibg=#992611 gui=NONE
				hi StatusLineNC guifg=#cc3319 guibg=#1a0a08 gui=NONE
				hi VertSplit guifg=#ff6b47 guibg=#1a0a08 gui=NONE
				hi Pmenu guifg=#ff6b47 guibg=#992611 gui=NONE
				hi PmenuSel guifg=#1a0a08 guibg=#ff6b47 gui=NONE
				hi PmenuSbar guibg=#992611 gui=NONE
				hi PmenuThumb guibg=#ff6b47 gui=NONE
				hi TabLine guifg=#ff6b47 guibg=#992611 gui=NONE
				hi TabLineSel guifg=#1a0a08 guibg=#ff6b47 gui=NONE
				hi TabLineFill guibg=#1a0a08 gui=NONE
				hi SignColumn guibg=#1a0a08 gui=NONE
				hi ColorColumn guibg=#992611 gui=NONE
				hi Folded guifg=#cc3319 guibg=#992611 gui=NONE
				hi FoldColumn guifg=#cc3319 guibg=#1a0a08 gui=NONE

				" Messages
				hi ErrorMsg guifg=#ff4422 guibg=#1a0a08 gui=NONE
				hi WarningMsg guifg=#ff8566 guibg=#1a0a08 gui=NONE
				hi ModeMsg guifg=#ff6b47 guibg=#1a0a08 gui=NONE
				hi MoreMsg guifg=#ff6b47 guibg=#1a0a08 gui=NONE
				hi Question guifg=#ff6b47 guibg=#1a0a08 gui=NONE

				" Diff
				hi DiffAdd guifg=#ff6b47 guibg=#992611 gui=NONE
				hi DiffChange guifg=#ff8566 guibg=#992611 gui=NONE
				hi DiffDelete guifg=#ff4422 guibg=#1a0a08 gui=NONE
				hi DiffText guifg=#1a0a08 guibg=#ff8566 gui=NONE

				" Spelling
				hi SpellBad guifg=#ff4422 gui=underline
				hi SpellCap guifg=#ff8566 gui=underline
				hi SpellRare guifg=#ff6b47 gui=underline
				hi SpellLocal guifg=#ff6b47 gui=underline

				" Misc
				hi Directory guifg=#ff6b47 gui=NONE
				hi Title guifg=#ff4422 gui=NONE
				hi Todo guifg=#1a0a08 guibg=#ff8566 gui=NONE
				hi Underlined guifg=#ff6b47 gui=underline
				hi Error guifg=#ff4422 guibg=#1a0a08 gui=NONE
				hi MatchParen guifg=#1a0a08 guibg=#ff8566 gui=NONE
			]])
		end,
	},
}
