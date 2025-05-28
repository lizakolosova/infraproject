#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing Docker and Docker Compose..."
sudo dnf update
sudo dnf -y install dnf-plugins-core
sudo dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
sudo dnf -y install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

sudo systemctl start docker
sudo systemctl enable docker

SECRETS_DIR="$SCRIPT_DIR/secrets"
mkdir -p "$SECRETS_DIR"

read -p "Enter database username: " DB_USER
read -s -p "Enter database password: " DB_PASSWORD
echo
echo "$DB_USER" | sudo tee "$SECRETS_DIR/db_user.txt" > /dev/null
echo "$DB_PASSWORD" | sudo tee "$SECRETS_DIR/db_password.txt" > /dev/null

read -p "Enter your DuckDNS token: " DUCKDNS_TOKEN
read -p "Enter your DuckDNS subdomain (e.g. good-bad.duckdns.org): " DUCKDNS_SUBDOMAIN
read -p "Enter your email address (for Let's Encrypt notifications): " LETSENCRYPT_EMAIL

cat > "$SCRIPT_DIR/.env" <<EOF
DUCKDNS_TOKEN=$DUCKDNS_TOKEN
DUCKDNS_SUBDOMAIN=$DUCKDNS_SUBDOMAIN
LETSENCRYPT_EMAIL=$LETSENCRYPT_EMAIL
EOF

echo "Preparation complete!"

if [ -f "$SCRIPT_DIR/obtain-certificate.sh" ]; then
    echo "Obtaining SSL certificates..."
    bash "$SCRIPT_DIR/obtain-certificate.sh"
fi

sudo usermod -aG docker "$USER"

echo "Switching to a new shell with docker group permissions for this script run..."

newgrp docker <<EONG
docker compose build
docker compose up -d
EONG

echo
echo "======================================================================"
echo "IMPORTANT: You have been added to the 'docker' group."
echo "You must log out and log back in (or reboot) for Docker group changes to fully take effect in new terminals."
echo "If you continue without logging out, please use 'sudo' for Docker commands outside this script."
echo "======================================================================"
echo

