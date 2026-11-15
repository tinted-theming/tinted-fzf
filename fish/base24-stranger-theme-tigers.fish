# Scheme name: Stranger Theme Tigers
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
" --color=bg:#181e18,fg:#f5f5f5,hl:#de935f"\
" --color=bg+:#38463a,fg+:#d3db86,hl+:#ffe492"\
" --color=info:#ff7f2a,border:#ff7f2a,prompt:#b5bd68"\
" --color=pointer:#b294bb,marker:#ea8484,spinner:#ea8484,header:#cc6666"
