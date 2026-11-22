# Scheme name: Penumbra Dark Contrast Plus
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
" --color=bg:#1d2024,fg:#999999,hl:#c58145"\
" --color=bg+:#404246,fg+:#58a061,hl+:#a39720"\
" --color=info:#7d82c0,border:#7d82c0,prompt:#58a061"\
" --color=pointer:#008fc6,marker:#cd6b76,spinner:#cd6b76,header:#cd6b76"
