#!/bin/bash
set -a
source .env
set +a

docker run --rm \
  -v "$(pwd)/letsencrypt:/etc/letsencrypt" \
  -v "$(pwd)/certbot-www:/var/www/certbot" \
  certbot/certbot certonly --webroot -w /var/www/certbot -d "$DUCKDNS_SUBDOMAIN"
