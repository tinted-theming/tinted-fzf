# Scheme name: carbonfox
# Scheme system: base16
# Scheme author: EdenEast (https://github.com/EdenEast)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#161616'
set -l color01 '#252525'
set -l color02 '#353535'
set -l color03 '#484848'
set -l color04 '#7b7c7e'
set -l color05 '#f2f4f8'
set -l color06 '#b6b8bb'
set -l color07 '#e4e4e5'
set -l color08 '#ee5396'
set -l color09 '#3ddbd9'
set -l color0A '#08bdba'
set -l color0B '#25be6a'
set -l color0C '#33b1ff'
set -l color0D '#78a9ff'
set -l color0E '#be95ff'
set -l color0F '#ff7eb6'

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
