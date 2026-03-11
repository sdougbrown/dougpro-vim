" dougpro airline theme — matches starship prompt and tmux statusline
" Palette: 75(light blue) 33(blue) 71(green) 220(gold) 160(red) 235(dark bg)

let g:airline#themes#dougpro#palette = {}

" Color format: [guifg, guibg, ctermfg, ctermbg, opts]

" --- Normal mode (blue, like the user/host starship segments) ---
let s:N1 = [ '#26292c', '#5fafff', 235, 75, 'bold' ]
let s:N2 = [ '#e4e4e4', '#0087ff', 254, 33 ]
let s:N3 = [ '#bcbcbc', '#26292c', 250, 235 ]
let g:airline#themes#dougpro#palette.normal = airline#themes#generate_color_map(s:N1, s:N2, s:N3)
let g:airline#themes#dougpro#palette.normal_modified = {
      \ 'airline_c': [ '#ffd700', '#26292c', 220, 235, '' ] }

" --- Insert mode (green, like the directory starship segment) ---
let s:I1 = [ '#26292c', '#5faf5f', 235, 71, 'bold' ]
let s:I2 = [ '#e4e4e4', '#3a7a3a', 254, 28 ]
let s:I3 = [ '#87d787', '#26292c', 114, 235 ]
let g:airline#themes#dougpro#palette.insert = airline#themes#generate_color_map(s:I1, s:I2, s:I3)
let g:airline#themes#dougpro#palette.insert_modified = {
      \ 'airline_c': [ '#ffd700', '#26292c', 220, 235, '' ] }
let g:airline#themes#dougpro#palette.insert_paste = {
      \ 'airline_a': [ s:I1[0], '#ffaf5f', s:I1[2], 215, 'bold' ] }

" --- Visual mode (gold, like the git starship segment) ---
let s:V1 = [ '#26292c', '#ffd700', 235, 220, 'bold' ]
let s:V2 = [ '#26292c', '#ffaf5f', 235, 215 ]
let s:V3 = [ '#ffd700', '#26292c', 220, 235 ]
let g:airline#themes#dougpro#palette.visual = airline#themes#generate_color_map(s:V1, s:V2, s:V3)
let g:airline#themes#dougpro#palette.visual_modified = {
      \ 'airline_c': [ '#ffd700', '#26292c', 220, 235, '' ] }

" --- Replace mode (red, like the prompt/error accent) ---
let g:airline#themes#dougpro#palette.replace = copy(g:airline#themes#dougpro#palette.insert)
let g:airline#themes#dougpro#palette.replace.airline_a = [ '#e4e4e4', '#d70000', 254, 160, 'bold' ]
let g:airline#themes#dougpro#palette.replace_modified = g:airline#themes#dougpro#palette.insert_modified

" --- Command mode (light blue accent) ---
let s:C1 = [ '#26292c', '#5fafff', 235, 75, 'bold' ]
let s:C2 = [ '#e4e4e4', '#444444', 254, 238 ]
let s:C3 = [ '#5fafff', '#26292c', 75, 235 ]
let g:airline#themes#dougpro#palette.commandline = airline#themes#generate_color_map(s:C1, s:C2, s:C3)

" --- Terminal mode (green, same as insert) ---
let g:airline#themes#dougpro#palette.terminal = airline#themes#generate_color_map(s:I1, s:I2, s:I3)

" --- Inactive windows (muted) ---
let s:IA1 = [ '#60666b', '#1c1c1c', 242, 234, '' ]
let s:IA2 = [ '#60666b', '#262626', 242, 235, '' ]
let s:IA3 = [ '#60666b', '#303030', 242, 236, '' ]
let g:airline#themes#dougpro#palette.inactive = airline#themes#generate_color_map(s:IA1, s:IA2, s:IA3)
let g:airline#themes#dougpro#palette.inactive_modified = {
      \ 'airline_c': [ '#af5fff', '', 135, '', '' ] }

" --- Error / Warning (ALE, etc.) ---
let g:airline#themes#dougpro#palette.accents = {
      \ 'red': [ '#d70000', '', 160, '' ] }

" Error and warning segments across modes
let s:error   = [ '#e4e4e4', '#d70000', 254, 160 ]
let s:warning = [ '#26292c', '#ffd700', 235, 220 ]
for s:mode in ['normal', 'insert', 'visual', 'replace', 'commandline', 'terminal']
  if has_key(g:airline#themes#dougpro#palette, s:mode)
    let g:airline#themes#dougpro#palette[s:mode]['airline_error']   = s:error
    let g:airline#themes#dougpro#palette[s:mode]['airline_warning'] = s:warning
  endif
endfor
