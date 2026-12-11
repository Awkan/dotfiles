echo -e ""
echo -e "${blue} Install Spotify...${default}"


# Add app to APT source with its GPG
curl -sS https://download.spotify.com/debian/pubkey_5384CE82BA52C83A.gpg | sudo gpg --dearmor --yes -o /etc/apt/trusted.gpg.d/spotify.gpg
echo "deb https://repository.spotify.com stable non-free" | sudo tee /etc/apt/sources.list.d/spotify.list

# Make install
sudo apt update
sudo apt install spotify-client

echo -e "${green} ...Done${default}"
