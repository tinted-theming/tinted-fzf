# Scheme name: Stranger Theme Starcourt
# Scheme system: base16
# Scheme author: Stranger Theme (https://github.com/stranger-theme/stranger-theme)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#1a1a2e'
set -l color01 '#2e2e42'
set -l color02 '#3d3d66'
set -l color03 '#8c77c3'
set -l color04 '#bababa'
set -l color05 '#eaeaea'
set -l color06 '#f6f6f6'
set -l color07 '#ffffff'
set -l color08 '#ff6b6b'
set -l color09 '#ffb347'
set -l color0A '#ffd700'
set -l color0B '#00fa9a'
set -l color0C '#00ced1'
set -l color0D '#ba55d3'
set -l color0E '#ff1493'
set -l color0F '#d78b1f'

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
