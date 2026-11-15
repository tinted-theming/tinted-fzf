# Scheme name: Stranger Theme Upside Down
# Scheme system: base16
# Scheme author: Stranger Theme (https://github.com/stranger-theme/stranger-theme)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#0d1117'
set -l color01 '#21252b'
set -l color02 '#2a3c4a'
set -l color03 '#7a8495'
set -l color04 '#c8c8c2'
set -l color05 '#f8f8f2'
set -l color06 '#fffffe'
set -l color07 '#ffffff'
set -l color08 '#e06c75'
set -l color09 '#d19a66'
set -l color0A '#e5c07b'
set -l color0B '#98c379'
set -l color0C '#56b6c2'
set -l color0D '#61afef'
set -l color0E '#c678dd'
set -l color0F '#a9723e'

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
