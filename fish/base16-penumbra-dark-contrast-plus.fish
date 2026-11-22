# Scheme name: Penumbra Dark Contrast Plus
# Scheme system: base16
# Scheme author: Neal McKee (https://github.com/nealmckee/penumbra)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#1d2024'
set -l color01 '#292b30'
set -l color02 '#404246'
set -l color03 '#5b5d62'
set -l color04 '#7f7f81'
set -l color05 '#999999'
set -l color06 '#bab8b4'
set -l color07 '#efe8dd'
set -l color08 '#cd6b76'
set -l color09 '#c58145'
set -l color0A '#a39720'
set -l color0B '#58a061'
set -l color0C '#009894'
set -l color0D '#008fc6'
set -l color0E '#7d82c0'
set -l color0F '#ac72b2'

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
