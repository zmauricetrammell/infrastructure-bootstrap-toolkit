#!/user/bin/env bash

set -e # Exit immediately if any command fails

echo "Updating system..."
sudo apt update
sudo apt upgrade -y

echo "Installing common packages..."
sudo apt install -y \
    curl \
    git \
    htop \
    ufw \
    fail2ban

echo "Configuring firewall..."
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw --force enable

echo "Bootstrap complete."