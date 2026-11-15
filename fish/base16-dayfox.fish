# Scheme name: dayfox
# Scheme system: base16
# Scheme author: EdenEast (https://github.com/EdenEast)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#f6f2ee'
set -l color01 '#dbd1dd'
set -l color02 '#d3c7bb'
set -l color03 '#534c45'
set -l color04 '#824d5b'
set -l color05 '#3d2b5a'
set -l color06 '#643f61'
set -l color07 '#f4ece6'
set -l color08 '#a5222f'
set -l color09 '#955f61'
set -l color0A '#ac5402'
set -l color0B '#396847'
set -l color0C '#287980'
set -l color0D '#2848a9'
set -l color0E '#6e33ce'
set -l color0F '#a440b5'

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
