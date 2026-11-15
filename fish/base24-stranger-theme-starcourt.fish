# Scheme name: Stranger Theme Starcourt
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
" --color=bg:#1a1a2e,fg:#eaeaea,hl:#ffb347"\
" --color=bg+:#3d3d66,fg+:#1effb8,hl+:#fff51e"\
" --color=info:#ff1493,border:#ff1493,prompt:#00fa9a"\
" --color=pointer:#ba55d3,marker:#ff8989,spinner:#ff8989,header:#ff6b6b"
