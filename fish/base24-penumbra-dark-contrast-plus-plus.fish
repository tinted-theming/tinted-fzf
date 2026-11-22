# Scheme name: Penumbra Dark Contrast Plus Plus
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
" --color=bg:#101317,fg:#a9a9a9,hl:#d88f4c"\
" --color=bg+:#393c42,fg+:#62b06c,hl+:#b4a724"\
" --color=info:#8a90d4,border:#8a90d4,prompt:#62b06c"\
" --color=pointer:#009edb,marker:#e17782,spinner:#e17782,header:#e17782"
