# Scheme name: Penumbra Dark
# Scheme system: base24
# Scheme author: Neal McKee (https://github.com/nealmckee/penumbra)
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l FZF_NON_COLOR_OPTS

for arg in (echo $FZF_DEFAULT_OPTS | tr " " "\n")
    if not string match -q -- "--color*" $arg
        set -a FZF_NON_COLOR_OPTS $arg
    end
end

set -Ux FZF_DEFAULT_OPTS "$FZF_NON_COLOR_OPTS"\
" --color=bg:#2c2e31,fg:#8b8b8b,hl:#b3763e"\
" --color=bg+:#484a4d,fg+:#4f9158,hl+:#948a1d"\
" --color=info:#7176ae,border:#7176ae,prompt:#4f9158"\
" --color=pointer:#0081b4,marker:#ba616a,spinner:#ba616a,header:#ba616a"
