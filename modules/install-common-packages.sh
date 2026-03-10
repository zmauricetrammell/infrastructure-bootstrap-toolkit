#!/user/bin/env bash
set -euo pipefail # exit if any command fails, error if variable undefined
set -x
IFS=$'\n\t' # separate fields with new line (formatting)

log() {
    echo "[COMMON] $1"
}

log "Installing common packages..."

sudo apt update

sudo apt install -y \
    curl \
    git \
    htop \
    ufw \
    fail2ban

log "Installation complete..."