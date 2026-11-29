# Scheme name: Lavense
# Scheme system: base24
# Scheme author: Madeline Hashcube &lt;hashcube.dev&gt;
# Template author: Tinted Theming (https://github.com/tinted-theming)

set -l FZF_NON_COLOR_OPTS

for arg in (echo $FZF_DEFAULT_OPTS | tr " " "\n")
    if not string match -q -- "--color*" $arg
        set -a FZF_NON_COLOR_OPTS $arg
    end
end

set -Ux FZF_DEFAULT_OPTS "$FZF_NON_COLOR_OPTS"\
" --color=bg:#4c143e,fg:#bca3b2,hl:#f3a286"\
" --color=bg+:#6a2b58,fg+:#9fec8e,hl+:#f4d084"\
" --color=info:#d0a4f0,border:#d0a4f0,prompt:#80d16e"\
" --color=pointer:#a3b7f3,marker:#f9c4d3,spinner:#f9c4d3,header:#f49ab6"
