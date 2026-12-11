echo -e ""
echo -e "${blue} Install oh-my-zsh ...${default}"

# Install ZSH
sudo apt install -y zsh

# Define default shell
chsh -s $(which zsh)

# Install oh-my-zsh
# TODO: Check GitHub ssh key existence
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc

echo -e "${green} ...Done${default}"
