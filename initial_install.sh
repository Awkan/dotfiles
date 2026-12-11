#!/bin/bash

cd "$(dirname "$(readlink -f "$0")")"

source ./colors.sh

################
# Presentation #
################

echo -e "
${yellow}
 ___________________________
|                           |
| Welcome to Awkan dotfiles |
|___________________________|
"

echo -e "${light_red}This install file will install some packages / programs in your computer."


###########
# INSTALL #
###########

echo -e "${blue}Update & upgrade system ...${default}"
sudo apt update
sudo apt upgrade
echo -e "${green} ...Done${default}"


echo -e "${blue}Install packages / programs ...${default}"
source ./_init/basic_packages.sh
source ./_init/bitwarden.sh
source ./_init/bruno.sh
source ./_init/discord.sh
source ./_init/docker.sh
source ./_init/ngrok.sh
source ./_init/mise.sh
source ./_init/nvim.sh
source ./_init/orca.sh
source ./_init/spotify.sh
source ./_init/zsh.sh
echo -e "${green} ...Done${default}"

echo -e "${blue}Update system ...${default}"
sudo apt autoremove -y
echo -e "${green} ...Done${default}"
