#!/user/bin/env bash

set -e # Exit immediately if any command fails

echo "Updating system..."
sudo apt update
sudo apt upgrade -y

log() {
    echo "[BOOTSTRAP] $1"
}

log "Installing Packages."

./modules/install-common-packages.sh
./modules/setup-firewall.sh
./modules/setup-ssh-hardening.sh

log "Bootstrap complete."