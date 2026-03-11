# dougpro-vim

A vim colorscheme and airline theme built around the "dougpro" terminal palette.

## Origin

This started as a custom [starship](https://starship.rs) prompt theme using a handful of ANSI 256 colors for powerline segments. Those same colors were carried into a tmux statusline, and eventually needed a matching vim environment.

The colorscheme is a fork of [flattown](https://github.com/blerins/flattown) by blerins -- flattown's syntax highlighting choices (purple functions, orange keywords, green strings, gold statements) were kept intact, but the background tones and accent colors were replaced with the dougpro palette to create a cohesive terminal experience across prompt, tmux, and vim.

## Palette

| Role        | Hex       | ANSI 256 | Usage                        |
|-------------|-----------|----------|------------------------------|
| Light blue  | `#5fafff` | 75       | Identifiers, directories     |
| Blue        | `#0087ff` | 33       | Types, builtins              |
| Green       | `#5faf5f` | 71       | Strings                      |
| Gold        | `#ffd700` | 220      | Statements, operators        |
| Red         | `#d70000` | 160      | Errors, defines, exceptions  |
| Background  | `#26292c` | 235      | Same as flattown             |
| Foreground  | `#e4e4e4` | 254      | Normal text                  |

## Includes

- `colors/dougpro-flattown.vim` -- colorscheme (256-color and GUI)
- `autoload/airline/themes/dougpro.vim` -- matching airline theme with mode-specific colors (blue normal, green insert, gold visual, red replace)

## Install

With [dein.vim](https://github.com/Shougo/dein.vim):

```vim
call dein#add('sdougbrown/dougpro-vim')
```

Then in your vimrc:

```vim
colorscheme dougpro-flattown
let g:airline_theme = 'dougpro'
```
