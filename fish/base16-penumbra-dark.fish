# Scheme name: Penumbra Dark
# Scheme system: base16
# Scheme author: Neal McKee (https://github.com/nealmckee/penumbra)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#2c2e31'
set -l color01 '#383a3d'
set -l color02 '#484a4d'
set -l color03 '#5e6063'
set -l color04 '#777879'
set -l color05 '#8b8b8b'
set -l color06 '#b4b1ad'
set -l color07 '#efe8dd'
set -l color08 '#ba616a'
set -l color09 '#b3763e'
set -l color0A '#948a1d'
set -l color0B '#4f9158'
set -l color0C '#008986'
set -l color0D '#0081b4'
set -l color0E '#7176ae'
set -l color0F '#9c67a1'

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
