# Scheme name: Stranger Theme The Lab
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
" --color=bg:#1a1d26,fg:#e0e5ec,hl:#ff851b"\
" --color=bg+:#3c3f48,fg+:#4cea5e,hl+:#fffa1e"\
" --color=info:#7fdbff,border:#7fdbff,prompt:#2ecc40"\
" --color=pointer:#b10dc9,marker:#ff5f54,spinner:#ff5f54,header:#ff4136"
