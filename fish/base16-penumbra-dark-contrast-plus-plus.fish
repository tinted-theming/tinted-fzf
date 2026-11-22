# Scheme name: Penumbra Dark Contrast Plus Plus
# Scheme system: base16
# Scheme author: Neal McKee (https://github.com/nealmckee/penumbra)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#101317'
set -l color01 '#1b1e23'
set -l color02 '#393c42'
set -l color03 '#575b62'
set -l color04 '#88898b'
set -l color05 '#a9a9a9'
set -l color06 '#c2c0bd'
set -l color07 '#eee8dd'
set -l color08 '#e17782'
set -l color09 '#d88f4c'
set -l color0A '#b4a724'
set -l color0B '#62b06c'
set -l color0C '#00a8a4'
set -l color0D '#009edb'
set -l color0E '#8a90d4'
set -l color0F '#be7fc4'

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
