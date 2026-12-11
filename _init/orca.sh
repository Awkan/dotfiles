echo -e ""
echo -e "${blue} Install Orca ...${default}"

# Orca adds its own menu entry and icons the first time it runs, and updates itself.
mkdir -p "$HOME/Applications"
curl -fL https://github.com/stablyai/orca/releases/latest/download/orca-linux.AppImage \
  -o "$HOME/Applications/orca-linux.AppImage"
chmod +x "$HOME/Applications/orca-linux.AppImage"

echo -e "${yellow}Launch Orca once from ~/Applications/orca-linux.AppImage to register it${default}"
echo -e "${green} ...Done${default}"
