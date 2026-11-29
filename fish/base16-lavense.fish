# Scheme name: Lavense
# Scheme system: base16
# Scheme author: Madeline Hashcube &lt;hashcube.dev&gt;
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#4c143e'
set -l color01 '#5b1f4b'
set -l color02 '#6a2b58'
set -l color03 '#773764'
set -l color04 '#834570'
set -l color05 '#bca3b2'
set -l color06 '#c4b4be'
set -l color07 '#cdc4c9'
set -l color08 '#f49ab6'
set -l color09 '#f3a286'
set -l color0A '#deb250'
set -l color0B '#80d16e'
set -l color0C '#54d1bc'
set -l color0D '#a3b7f3'
set -l color0E '#d0a4f0'
set -l color0F '#ec9ad1'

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
