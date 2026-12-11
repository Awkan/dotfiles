#!/bin/bash

# Also sourced by install.sh: it must not exit, and it may cd into the repository root only.
cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"

source ./env 2>/dev/null
source ./colors.sh

# Removes $1 only when it is a link into the dotfiles: a real file is never deleted.
remove_link() {
    if [ -L "$1" ]; then
        case "$(readlink "$1")" in
            "$DOTFILES"/*) rm "$1" && echo "  removed $1" ;;
            *) echo -e "  ${yellow}kept $1: links outside the dotfiles${default}" ;;
        esac
    elif [ -e "$1" ]; then
        echo -e "  ${yellow}kept $1: real file, not a dotfiles link${default}"
    fi
}

# Same, for every entry of directory $1.
remove_links_in() {
    [ -d "$1" ] || return 0
    for entry in "$1"/* "$1"/.[!.]*; do
        [ -e "$entry" ] || [ -L "$entry" ] || continue
        remove_link "$entry"
    done
}

# Removes directory $1 when nothing is left in it.
remove_dir_if_empty() {
    [ -d "$1" ] && rmdir "$1" 2>/dev/null && echo "  removed $1"
}

echo -e ""
echo -e "${red}Delete the dotfiles config...${default}"

echo -e "${light_red}claude${default}"
for file in CLAUDE.md RTK.md statusline.sh keybindings.json; do
    remove_link "$HOME/.claude/$file"
done
remove_link "$HOME/.claude/rules/personal"

echo -e "${light_red}git${default}"
remove_link "$HOME/.gitconfig"
remove_link "$HOME/.gitignore"

echo -e "${light_red}neovim${default}"
remove_link "$HOME/.config/nvim/init.vim"
remove_link "$HOME/.config/nvim/pluggedconf"
remove_links_in "$HOME/.config/nvim/autoload"
remove_links_in "$HOME/.config/nvim/UltiSnips"

echo -e "${light_red}vim${default}"
remove_link "$HOME/.vimrc"

echo -e "${light_red}zsh${default}"
remove_link "$HOME/.zshrc"
remove_link "$HOME/.zshrc.d"

echo -e "${green}...Done${default}"
