# Scheme name: Penumbra Light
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
" --color=bg:#efe8dd,fg:#8b8b8b,hl:#b4763e"\
" --color=bg+:#d1ccc5,fg+:#509259,hl+:#958a1c"\
" --color=info:#7177b0,border:#7177b0,prompt:#509259"\
" --color=pointer:#0082b5,marker:#bb626b,spinner:#bb626b,header:#bb626b"
