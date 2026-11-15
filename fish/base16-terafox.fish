# Scheme name: terafox
# Scheme system: base16
# Scheme author: EdenEast (https://github.com/EdenEast)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#152528'
set -l color01 '#1d3337'
set -l color02 '#254147'
set -l color03 '#4e5157'
set -l color04 '#587b7b'
set -l color05 '#e6eaea'
set -l color06 '#cbd9d8'
set -l color07 '#eeeeee'
set -l color08 '#e85c51'
set -l color09 '#ff8349'
set -l color0A '#fda47f'
set -l color0B '#7aa4a1'
set -l color0C '#a1cdd8'
set -l color0D '#5a93aa'
set -l color0E '#ad5c7c'
set -l color0F '#cb7985'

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
