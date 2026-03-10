#!/user/bin/env bash
set -euo pipefail # exit if any command fails, error if variable undefined
set -x
IFS=$'\n\t' # separate fields with new line (formatting)

log() {
    echo "[SSH] $1"
}

SSHD_CONFIG="/etc/ssh/sshd_config"
BACKUP_PATH="/etc/ssh/sshd_config.bak"

log "Backing up sshd_config"
sudo cp "$SSHD_CONFIG" "$BACKUP_PATH"

log "Disabling root login"
sudo sed -i 's/^#\?PermitRootLogin.*/PermitRootLogin no/' "$SSHD_CONFIG"

log "Disabling password authentication"
sudo sed -i 's/^#\?PasswordAuthentication.*/PasswordAuthentication no/' "$SSHD_CONFIG"

log "Enabling public key authentication"
sudo sed -i 's/^#\?PubkeyAuthentication.*/PubkeyAuthentication yes/' "$SSHD_CONFIG"

log "Disabling challenge-response authentication"
sudo sed -i 's/^#\?KbdInteractiveAuthentication.*/KbdInteractiveAuthentication no/' "$SSHD_CONFIG" || true
sudo sed -i 's/^#\?ChallengeResponseAuthentication.*/ChallengeResponseAuthentication no/' "$SSHD_CONFIG" || true

log "Validating sshd configuration"
sudo sshd -t

log "Restarting SSH service"
sudo systemctl restart ssh

log "SSH hardening complete"