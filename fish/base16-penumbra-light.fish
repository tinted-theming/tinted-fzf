# Scheme name: Penumbra Light
# Scheme system: base16
# Scheme author: Neal McKee (https://github.com/nealmckee/penumbra)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#efe8dd'
set -l color01 '#dfd9d0'
set -l color02 '#d1ccc5'
set -l color03 '#b4b1ad'
set -l color04 '#a19f9d'
set -l color05 '#8b8b8b'
set -l color06 '#5e6063'
set -l color07 '#2c2e31'
set -l color08 '#bb626b'
set -l color09 '#b4763e'
set -l color0A '#958a1c'
set -l color0B '#509259'
set -l color0C '#008a87'
set -l color0D '#0082b5'
set -l color0E '#7177b0'
set -l color0F '#9d68a2'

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
