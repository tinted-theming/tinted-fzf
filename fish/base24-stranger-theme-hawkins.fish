# Scheme name: Stranger Theme Hawkins
# Scheme system: base24
# Scheme author: Stranger Theme (https://github.com/stranger-theme/stranger-theme)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l FZF_NON_COLOR_OPTS

for arg in (echo $FZF_DEFAULT_OPTS | tr " " "\n")
    if not string match -q -- "--color*" $arg
        set -a FZF_NON_COLOR_OPTS $arg
    end
end

set -Ux FZF_DEFAULT_OPTS "$FZF_NON_COLOR_OPTS"\
" --color=bg:#2c2218,fg:#e8dcc8,hl:#d08770"\
" --color=bg+:#4d4339,fg+:#c1dcaa,hl+:#ffe9a9"\
" --color=info:#d4a574,border:#d4a574,prompt:#a3be8c"\
" --color=pointer:#b48ead,marker:#dd7f88,spinner:#dd7f88,header:#bf616a"
