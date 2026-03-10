#!/user/bin/env bash
set -euo pipefail # exit if any command fails, error if variable undefined
set -x
IFS=$'\n\t' # separate fields with new line (formatting)

log() {
    echo "[FIREWALL] $1"
}

log "Configuring firewall..."

sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw --force enable

log "Configuration complete..."