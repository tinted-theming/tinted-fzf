# Scheme name: Stranger Theme Dimension X
# Scheme system: base16
# Scheme author: Stranger Theme (https://github.com/stranger-theme/stranger-theme)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#1e1a1a'
set -l color01 '#322e2e'
set -l color02 '#523535'
set -l color03 '#9a7c7c'
set -l color04 '#b8a5a5'
set -l color05 '#e8d5d5'
set -l color06 '#f4e1e1'
set -l color07 '#ffffff'
set -l color08 '#ff55aa'
set -l color09 '#ff6b6b'
set -l color0A '#bca89f'
set -l color0B '#8b7355'
set -l color0C '#d19a66'
set -l color0D '#c678dd'
set -l color0E '#e06c75'
set -l color0F '#d74343'

set -l FZF_NON_COLOR_OPTS

for arg in (echo $FZF_DEFAULT_OPTS | tr " " "\n")
    if not string match -q -- "--color*" $arg
        set -a FZF_NON_COLOR_OPTS $arg
    end
end

set -Ux FZF_DEFAULT_OPTS "$FZF_NON_COLOR_OPTS"\
" --color=bg+:$color01,bg:$color00,spinner:$color0C,hl:$color0D"\
" --color=fg:$color04,header:$color0D,info:$color0A,pointer:$color0C"\
" --color=marker:$color0C,fg+:$color06,prompt:$color0A,hl+:$color0D"
