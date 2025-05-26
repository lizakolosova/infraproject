#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing Docker and Docker Compose..."
sudo dnf -y install dnf-plugins-core
sudo dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
sudo dnf -y install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker $USER
newgrp docker

SECRETS_DIR="$SCRIPT_DIR/secrets"
mkdir -p "$SECRETS_DIR"

read -p "Enter database username: " DB_USER
read -s -p "Enter database password: " DB_PASSWORD
echo
echo "$DB_USER" | sudo tee "$SECRETS_DIR/db_user.txt" > /dev/null
echo "$DB_PASSWORD" | sudo tee "$SECRETS_DIR/db_password.txt" > /dev/null

read -p "Enter your DuckDNS token: " DUCKDNS_TOKEN
read -p "Enter your DuckDNS subdomain (e.g. good-bad.duckdns.org): " DUCKDNS_SUBDOMAIN

cat > "$SCRIPT_DIR/.env" <<EOF
DUCKDNS_TOKEN=$DUCKDNS_TOKEN
DUCKDNS_SUBDOMAIN=$DUCKDNS_SUBDOMAIN
EOF

echo "Preparation complete!"
echo "You can now run: cd \"$SCRIPT_DIR\" && docker compose up -d"

