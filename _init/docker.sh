echo -e ""
echo -e "${blue} Install docker ...${default}"

# SETTING UP REPOSITORY
# =====================

# Skip it when a Docker repository is already declared: two declarations with different
# Signed-By make apt update fail.
if ! grep -rqs download.docker.com /etc/apt/sources.list /etc/apt/sources.list.d/; then
  # Add Docker's official GPG Key
  sudo install -m 0755 -d /etc/apt/keyrings
  sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
  sudo chmod a+r /etc/apt/keyrings/docker.asc

  # Set up stable repository for x86_64 / amd64
  echo "deb [arch=amd64 signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
    $(. /etc/os-release && echo "$VERSION_CODENAME") stable" \
    | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
fi

# INSTALL DOCKER ENGINE - COMMUNITY
# =================================

# Install
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io

# MAKE DOCKER USABLE AS NON-ROOT USER
# ===================================

# Then create a docker group if not exists and add me in this group
[ $(getent group docker) ] || sudo groupadd docker > /dev/null 2>&1
sudo usermod -aG docker $USER

# Active changes to groups
#newgrp docker

# CHECK INSTALLATION
# ==================
sudo docker run hello-world

# INSTALL PLUGINS
# ===============

# Compose

DOCKER_CONFIG=${DOCKER_CONFIG:-$HOME/.docker}
mkdir -p $DOCKER_CONFIG/cli-plugins
curl -SL https://github.com/docker/compose/releases/download/v2.39.2/docker-compose-linux-x86_64 -o $DOCKER_CONFIG/cli-plugins/docker-compose

chmod +x $DOCKER_CONFIG/cli-plugins/docker-compose

docker compose version

echo -e "${green} ...Done${default}"

