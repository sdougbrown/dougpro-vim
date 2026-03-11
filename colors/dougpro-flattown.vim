" dougpro-flattown — flattown syntax highlighting with dougpro terminal palette
" Based on flattown by blerins, modified to align with the dougpro color theme
"
" Background:  #26292c (same as flattown)
" Foreground:  #e4e4e4 (dougpro fg)
" Accent blue: #5fafff / #0087ff
" Green:       #5faf5f
" Yellow/Gold: #ffd700
" Red:         #d70000

set background=dark
if version > 580
	hi clear
	if exists("syntax_on")
		syntax reset
	endif
endif

set t_Co=256
let g:colors_name = "dougpro-flattown"

" --- Core UI ---
hi Normal guifg=#e4e4e4 guibg=#26292c guisp=#26292c gui=NONE ctermfg=254 ctermbg=235 cterm=NONE
hi Cursor guifg=#26292c guibg=#d7ffff guisp=#d7ffff gui=NONE ctermfg=235 ctermbg=195 cterm=NONE
hi CursorLine guifg=NONE guibg=#2d3033 guisp=#2d3033 gui=NONE ctermfg=NONE ctermbg=234 cterm=NONE
hi CursorColumn guifg=NONE guibg=#3b3e40 guisp=#3b3e40 gui=NONE ctermfg=NONE ctermbg=235 cterm=NONE
hi ColorColumn guifg=NONE guibg=#3b3e40 guisp=#3b3e40 gui=NONE ctermfg=NONE ctermbg=235 cterm=NONE
hi LineNr guifg=#3a3a4a guibg=#2c2f31 guisp=#2c2f31 gui=NONE ctermfg=238 ctermbg=235 cterm=NONE
hi VertSplit guifg=#3a3a4a guibg=#3a3a4a guisp=#3a3a4a gui=NONE ctermfg=238 ctermbg=238 cterm=NONE
hi NonText guifg=#3a3a4a guibg=NONE guisp=NONE gui=NONE ctermfg=238 ctermbg=NONE cterm=NONE
hi Ignore guifg=#3a3a4a guibg=NONE guisp=NONE gui=NONE ctermfg=238 ctermbg=NONE cterm=NONE

" --- Syntax (flattown choices, tuned to dougpro palette) ---
hi Comment guifg=#60666b guibg=NONE guisp=NONE gui=NONE ctermfg=242 ctermbg=NONE cterm=NONE
hi Todo guifg=#87d7d7 guibg=NONE guisp=NONE gui=bold ctermfg=116 ctermbg=NONE cterm=bold

hi Function guifg=#af87d7 guibg=NONE guisp=NONE gui=NONE ctermfg=140 ctermbg=NONE cterm=NONE
hi Identifier guifg=#5fafff guibg=NONE guisp=NONE gui=NONE ctermfg=75 ctermbg=NONE cterm=NONE
hi Type guifg=#0087ff guibg=NONE guisp=NONE gui=NONE ctermfg=33 ctermbg=NONE cterm=NONE
hi Directory guifg=#5fafff guibg=NONE guisp=NONE gui=NONE ctermfg=75 ctermbg=NONE cterm=NONE
hi Special guifg=#d70000 guibg=NONE guisp=NONE gui=NONE ctermfg=160 ctermbg=NONE cterm=NONE

hi Float guifg=#87d787 guibg=NONE guisp=NONE gui=NONE ctermfg=114 ctermbg=NONE cterm=NONE
hi Character guifg=#87d787 guibg=NONE guisp=NONE gui=NONE ctermfg=114 ctermbg=NONE cterm=NONE
hi Number guifg=#87d787 guibg=NONE guisp=NONE gui=NONE ctermfg=114 ctermbg=NONE cterm=NONE
hi Boolean guifg=#87d787 guibg=NONE guisp=NONE gui=NONE ctermfg=114 ctermbg=NONE cterm=NONE
hi Constant guifg=#87d787 guibg=NONE guisp=NONE gui=NONE ctermfg=114 ctermbg=NONE cterm=NONE

hi String guifg=#5faf5f guibg=NONE guisp=NONE gui=NONE ctermfg=71 ctermbg=NONE cterm=NONE

hi Statement guifg=#ffd700 guibg=NONE guisp=NONE gui=NONE ctermfg=220 ctermbg=NONE cterm=NONE
hi PreProc guifg=#fa9a4b guibg=NONE guisp=NONE gui=NONE ctermfg=215 ctermbg=NONE cterm=NONE
hi Define guifg=#d70000 guibg=NONE guisp=NONE gui=NONE ctermfg=160 ctermbg=NONE cterm=NONE
hi Include guifg=#d70000 guibg=NONE guisp=NONE gui=NONE ctermfg=160 ctermbg=NONE cterm=NONE
hi Macro guifg=#d70000 guibg=NONE guisp=NONE gui=NONE ctermfg=160 ctermbg=NONE cterm=NONE
hi Exception guifg=#d70000 guibg=NONE guisp=NONE gui=NONE ctermfg=160 ctermbg=NONE cterm=NONE

hi Conditional guifg=#ffaf5f guibg=NONE guisp=NONE gui=NONE ctermfg=215 ctermbg=NONE cterm=NONE
hi Repeat guifg=#ffaf5f guibg=NONE guisp=NONE gui=NONE ctermfg=215 ctermbg=NONE cterm=NONE
hi Keyword guifg=#fa9a4b guibg=NONE guisp=NONE gui=NONE ctermfg=215 ctermbg=NONE cterm=NONE
hi Operator guifg=#ffd700 guibg=NONE guisp=NONE gui=NONE ctermfg=220 ctermbg=NONE cterm=NONE
hi StorageClass guifg=#ffd700 guibg=NONE guisp=NONE gui=NONE ctermfg=220 ctermbg=NONE cterm=NONE

" --- Ruby ---
hi rubySymbol guifg=#87d787 guibg=NONE guisp=NONE gui=NONE ctermfg=114 ctermbg=NONE cterm=NONE
hi rubyStringDelimiter guifg=#448544 guibg=NONE guisp=NONE gui=NONE ctermfg=28 ctermbg=NONE cterm=NONE
hi rubyInterpolationDelimiter guifg=#448544 guibg=NONE guisp=NONE gui=NONE ctermfg=28 ctermbg=NONE cterm=NONE
hi rubyRegexp guifg=#ffaf5f guibg=NONE guisp=NONE gui=NONE ctermfg=215 ctermbg=NONE cterm=NONE
hi rubyRegexpDelimiter guifg=#ffaf5f guibg=NONE guisp=NONE gui=NONE ctermfg=215 ctermbg=NONE cterm=NONE
hi rubyExceptional guifg=#ffd700 guibg=NONE guisp=NONE gui=NONE ctermfg=220 ctermbg=NONE cterm=NONE

" --- HTML ---
hi htmltagname guifg=#87d787 guibg=NONE guisp=NONE gui=NONE ctermfg=114 ctermbg=NONE cterm=NONE
hi htmltag guifg=#87d787 guibg=NONE guisp=NONE gui=NONE ctermfg=114 ctermbg=NONE cterm=NONE
hi htmlendtag guifg=#87d787 guibg=NONE guisp=NONE gui=NONE ctermfg=114 ctermbg=NONE cterm=NONE

" --- CSS ---
hi csspseudoclassid guifg=#5fafff guibg=NONE guisp=NONE gui=NONE ctermfg=75 ctermbg=NONE cterm=NONE
hi cssclassname guifg=#5fafff guibg=NONE guisp=NONE gui=NONE ctermfg=75 ctermbg=NONE cterm=NONE

" --- Python ---
hi pythonBuiltin guifg=#0087ff guibg=NONE guisp=NONE gui=NONE ctermfg=33 ctermbg=NONE cterm=NONE

" --- UI elements ---
hi WildMenu guifg=#26292c guibg=#ffd700 guisp=#ffd700 gui=NONE ctermfg=235 ctermbg=220 cterm=NONE
hi SpecialComment guifg=#e4e4e4 guibg=NONE guisp=NONE gui=NONE ctermfg=254 ctermbg=NONE cterm=NONE
hi Typedef guifg=#5fafff guibg=NONE guisp=NONE gui=NONE ctermfg=75 ctermbg=NONE cterm=NONE
hi Title guifg=#e4e4e4 guibg=NONE guisp=NONE gui=bold ctermfg=254 ctermbg=NONE cterm=bold
hi Folded guifg=#60666b guibg=#26292c guisp=#26292c gui=NONE ctermfg=242 ctermbg=235 cterm=NONE
hi FoldColumn guifg=#60666b guibg=#26292c guisp=#26292c gui=NONE ctermfg=242 ctermbg=235 cterm=NONE
hi PreCondit guifg=#ffaf5f guibg=NONE guisp=NONE gui=NONE ctermfg=215 ctermbg=NONE cterm=NONE

hi StatusLine guifg=#e4e4e4 guibg=#2d3033 guisp=#2d3033 gui=bold ctermfg=254 ctermbg=234 cterm=bold
hi StatusLineNC guifg=#bcbcbc guibg=#2c2f31 guisp=#2c2f31 gui=NONE ctermfg=250 ctermbg=235 cterm=NONE

hi DiffText guifg=NONE guibg=#2E4052 guisp=#2E4052 gui=bold ctermfg=NONE ctermbg=239 cterm=bold
hi DiffChange guifg=NONE guibg=#1e2a3a guisp=#1e2a3a gui=NONE ctermfg=NONE ctermbg=236 cterm=NONE
hi DiffAdd guifg=#e4e4e4 guibg=#2a5f2a guisp=#2a5f2a gui=bold ctermfg=254 ctermbg=22 cterm=bold
hi DiffDelete guifg=#8F433D guibg=#8F433D guisp=#8F433D gui=NONE ctermfg=95 ctermbg=95 cterm=NONE

hi ErrorMsg guifg=#e4e4e4 guibg=#d70000 guisp=#d70000 gui=NONE ctermfg=254 ctermbg=160 cterm=NONE
hi WarningMsg guifg=#e4e4e4 guibg=#d70000 guisp=#d70000 gui=NONE ctermfg=254 ctermbg=160 cterm=NONE
hi ModeMsg guifg=#bcbcbc guibg=#26292c guisp=#26292c gui=NONE ctermfg=250 ctermbg=235 cterm=NONE
hi Question guifg=#bcbcbc guibg=#26292c guisp=#26292c gui=NONE ctermfg=250 ctermbg=235 cterm=NONE
hi Debug guifg=#e4e4e4 guibg=NONE guisp=NONE gui=NONE ctermfg=254 ctermbg=NONE cterm=NONE

hi PMenu guifg=#bcbcbc guibg=#2d3033 guisp=#2d3033 gui=NONE ctermfg=250 ctermbg=234 cterm=NONE
hi PMenuSel guifg=#26292c guibg=#5fafff guisp=#5fafff gui=bold ctermfg=235 ctermbg=75 cterm=bold
hi PMenuSbar guifg=#bcbcbc guibg=#3b3e40 guisp=#3b3e40 gui=NONE ctermfg=250 ctermbg=235 cterm=NONE
hi PMenuThumb guifg=#60666b guibg=#3a3a4a guisp=#3a3a4a gui=NONE ctermfg=242 ctermbg=238 cterm=NONE

hi Search guifg=#26292c guibg=#ffd700 guisp=#ffd700 gui=NONE ctermfg=235 ctermbg=220 cterm=NONE
hi MatchParen guifg=#26292c guibg=#fa9a4b guisp=#fa9a4b gui=underline ctermfg=235 ctermbg=215 cterm=underline
hi Visual guifg=NONE guibg=#414549 guisp=#414549 gui=NONE ctermfg=NONE ctermbg=237 cterm=NONE
hi VisualNOS guifg=NONE guibg=#414549 guisp=#414549 gui=NONE ctermfg=NONE ctermbg=237 cterm=NONE
hi SpecialKey guifg=#3a3a4a guibg=#3b3e40 guisp=#3b3e40 gui=NONE ctermfg=238 ctermbg=235 cterm=NONE

hi Label guifg=#e4e4e4 guibg=NONE guisp=NONE gui=NONE ctermfg=254 ctermbg=NONE cterm=NONE
hi Delimiter guifg=#e4e4e4 guibg=NONE guisp=NONE gui=NONE ctermfg=254 ctermbg=NONE cterm=NONE
hi Tag guifg=#5fafff guibg=NONE guisp=NONE gui=NONE ctermfg=75 ctermbg=NONE cterm=NONE
hi Structure guifg=#5fafff guibg=NONE guisp=NONE gui=NONE ctermfg=75 ctermbg=NONE cterm=NONE
hi Underlined guifg=NONE guibg=NONE guisp=NONE gui=underline ctermfg=NONE ctermbg=NONE cterm=underline

" --- Tabs ---
hi TabLineSel guifg=#e4e4e4 guibg=#26292c guisp=#26292c gui=bold ctermfg=254 ctermbg=235 cterm=bold
hi TabLine guifg=#60666b guibg=#212325 guisp=#212325 gui=NONE ctermfg=242 ctermbg=232 cterm=NONE
hi TabLineFill guifg=#e4e4e4 guibg=#212325 guisp=#212325 gui=NONE ctermfg=254 ctermbg=232 cterm=NONE

" --- Indent guides ---
hi IndentGuidesOdd guifg=#e4e4e4 guibg=#2c2f31 guisp=#2c2f31 gui=NONE ctermfg=254 ctermbg=235 cterm=NONE
hi IndentGuidesEven guifg=#e4e4e4 guibg=#3b3e40 guisp=#3b3e40 gui=bold ctermfg=254 ctermbg=235 cterm=NONE

" --- SignColumn / GitGutter ---
hi SignColumn guifg=NONE guibg=#121220 guisp=NONE gui=NONE ctermfg=NONE ctermbg=235 cterm=NONE
