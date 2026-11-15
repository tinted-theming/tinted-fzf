# Scheme name: Stranger Theme Upside Down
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
" --color=bg:#0d1117,fg:#f8f8f2,hl:#d19a66"\
" --color=bg+:#2a3c4a,fg+:#b6e197,hl+:#ffde99"\
" --color=info:#c678dd,border:#c678dd,prompt:#98c379"\
" --color=pointer:#61afef,marker:#fe8a93,spinner:#fe8a93,header:#e06c75"
