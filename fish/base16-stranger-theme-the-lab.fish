# Scheme name: Stranger Theme The Lab
# Scheme system: base16
# Scheme author: Stranger Theme (https://github.com/stranger-theme/stranger-theme)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#1a1d26'
set -l color01 '#2e313a'
set -l color02 '#3c3f48'
set -l color03 '#73879c'
set -l color04 '#b0b5bc'
set -l color05 '#e0e5ec'
set -l color06 '#ecf1f8'
set -l color07 '#ffffff'
set -l color08 '#ff4136'
set -l color09 '#ff851b'
set -l color0A '#ffdc00'
set -l color0B '#2ecc40'
set -l color0C '#39cccc'
set -l color0D '#b10dc9'
set -l color0E '#7fdbff'
set -l color0F '#d75d00'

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
