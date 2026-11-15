# Scheme name: duskfox
# Scheme system: base16
# Scheme author: EdenEast (https://github.com/EdenEast)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#232136'
set -l color01 '#2d2a45'
set -l color02 '#373354'
set -l color03 '#47407d'
set -l color04 '#6e6a86'
set -l color05 '#e0def4'
set -l color06 '#cdcbe0'
set -l color07 '#e2e0f7'
set -l color08 '#eb6f92'
set -l color09 '#ea9a97'
set -l color0A '#f6c177'
set -l color0B '#a3be8c'
set -l color0C '#9ccfd8'
set -l color0D '#569fba'
set -l color0E '#c4a7e7'
set -l color0F '#eb98c3'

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
