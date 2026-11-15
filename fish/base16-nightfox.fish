# Scheme name: nightfox
# Scheme system: base16
# Scheme author: EdenEast (https://github.com/EdenEast)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#192330'
set -l color01 '#212e3f'
set -l color02 '#29394f'
set -l color03 '#575860'
set -l color04 '#71839b'
set -l color05 '#cdcecf'
set -l color06 '#aeafb0'
set -l color07 '#e4e4e5'
set -l color08 '#c94f6d'
set -l color09 '#f4a261'
set -l color0A '#dbc074'
set -l color0B '#81b29a'
set -l color0C '#63cdcf'
set -l color0D '#719cd6'
set -l color0E '#9d79d6'
set -l color0F '#d67ad2'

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
