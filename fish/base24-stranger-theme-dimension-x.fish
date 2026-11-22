# Scheme name: Stranger Theme Dimension X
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
" --color=bg:#1e1a1a,fg:#e8d5d5,hl:#ff6b6b"\
" --color=bg+:#523535,fg+:#adcc9c,hl+:#efb884"\
" --color=info:#ff55aa,border:#ff55aa,prompt:#8fae7e"\
" --color=pointer:#c678dd,marker:#ff8989,spinner:#ff8989,header:#ff6b6b"
