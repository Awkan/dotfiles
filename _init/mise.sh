echo -e ""
echo -e "${blue} Install mise ...${default}"

# Installs into ~/.local/bin, already in the PATH set by zsh/zshrc.d/01-exports.zshrc
curl -fsSL https://mise.run | sh

echo -e "${green} ...Done${default}"
