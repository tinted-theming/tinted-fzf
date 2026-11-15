# Scheme name: Stranger Theme Tigers
# Scheme system: base16
# Scheme author: Stranger Theme (https://github.com/stranger-theme/stranger-theme)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l color00 '#181e18'
set -l color01 '#2c322c'
set -l color02 '#38463a'
set -l color03 '#758975'
set -l color04 '#c5c5c5'
set -l color05 '#f5f5f5'
set -l color06 '#ffffff'
set -l color07 '#ffffff'
set -l color08 '#cc6666'
set -l color09 '#de935f'
set -l color0A '#f0c674'
set -l color0B '#b5bd68'
set -l color0C '#81a2be'
set -l color0D '#b294bb'
set -l color0E '#ff7f2a'
set -l color0F '#b66b37'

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
