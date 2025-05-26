#!/bin/bash
set -e
set -a
source .env
set +a

if [[ -z "$DUCKDNS_SUBDOMAIN" || -z "$DUCKDNS_TOKEN" ]]; then
  echo "Please set DUCKDNS_SUBDOMAIN and DUCKDNS_TOKEN in your .env file."
  exit 1
fi

cat > duckdns.ini <<EOF
dns_duckdns_token = $DUCKDNS_TOKEN
EOF
chmod 600 duckdns.ini

docker run --rm \
  -v "$(pwd)/letsencrypt:/etc/letsencrypt" \
  -v "$(pwd)/duckdns.ini:/conf/duckdns.ini" \
  infinityofspace/certbot_dns_duckdns:latest \
  certonly \
  --non-interactive \
  --agree-tos \
  --email liza.kolosova@student.kdg.be \
  --preferred-challenges dns \
  --authenticator dns-duckdns \
  --dns-duckdns-credentials /conf/duckdns.ini \
  --dns-duckdns-propagation-seconds 60 \
  -d "$DUCKDNS_SUBDOMAIN"

echo "Certificate obtained for $DUCKDNS_SUBDOMAIN!"

if [ ! -f "$(pwd)/letsencrypt/options-ssl-nginx.conf" ]; then
  echo "Downloading options-ssl-nginx.conf..."
  curl -s -o "$(pwd)/letsencrypt/options-ssl-nginx.conf" https://raw.githubusercontent.com/certbot/certbot/master/certbot-nginx/certbot_nginx/_internal/tls_configs/options-ssl-nginx.conf
fi

if [ ! -f "$(pwd)/letsencrypt/ssl-dhparams.pem" ]; then
  echo "Downloading ssl-dhparams.pem..."
  curl -s -o "$(pwd)/letsencrypt/ssl-dhparams.pem" https://raw.githubusercontent.com/certbot/certbot/master/certbot/certbot/ssl-dhparams.pem
fi

if docker ps | grep -q nginx; then
  echo "Restarting nginx container..."
  docker compose restart nginx
fi

