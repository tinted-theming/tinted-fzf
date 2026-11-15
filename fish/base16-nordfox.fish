# Scheme name: nordfox
# Scheme system: base16
# Scheme author: EdenEast (https://github.com/EdenEast)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#2e3440'
set -l color01 '#39404f'
set -l color02 '#444c5e'
set -l color03 '#465780'
set -l color04 '#7e8188'
set -l color05 '#cdcecf'
set -l color06 '#abb1bb'
set -l color07 '#e7ecf4'
set -l color08 '#bf616a'
set -l color09 '#c9826b'
set -l color0A '#ebcb8b'
set -l color0B '#a3be8c'
set -l color0C '#88c0d0'
set -l color0D '#81a1c1'
set -l color0E '#b48ead'
set -l color0F '#bf88bc'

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
