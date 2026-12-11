#!/bin/bash

echo -e "${blue}Install Claude Code config...${default}"

mkdir -p "$HOME/.claude/rules"

# ln refuses to replace a real file: move any existing one aside first.
for file in CLAUDE.md RTK.md statusline.sh keybindings.json; do
    ln -sfn "$DOTFILES/claude/$file" "$HOME/.claude/$file"
done

# rules/ stays a real folder: work rules from another repository can sit next to these ones.
ln -sfn "$DOTFILES/claude/rules" "$HOME/.claude/rules/personal"

echo -e "${yellow}The status line also needs, in ~/.claude/settings.json:${default}"
echo -e "${yellow}  \"statusLine\": {\"type\": \"command\", \"command\": \"bash ~/.claude/statusline.sh\"}${default}"
echo -e "${green}...Done${default}"
