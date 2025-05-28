# Overview of my containers
## In summary:
##### lkapp = backend logic. I store my web api there. Talks to the database, and handles requests from the frontend.
##### lkdb = PostgreSQL database.
##### lkfrontend = website files. Serves frontend files (HTML, CSS, JavaScript) to users’ browsers so they can see and use website.
##### lk_nginx = traffic manager and HTTPS. Handles incoming internet traffic, manages HTTPS certificates, and directs requests.
##### lkduckdns = Keeps my DuckDNS domain name updated with current IP address, so people can always reach site even if IP changes. 
##### lkcertduck = keeps my site secure. Automatically renews HTTPS certificates, so site stays secure and browsers don’t show security warnings. 
## Structure:
![img.png](img.png)
## How to run my project: 
### Create VM: 
##### You do all the steps as on the slides, but this is what you really need to pay attention to:
#### The script won't work without this image.
![img_2.png](img_2.png)
#### Size should be B2s otherwise it won't run.
![img_3.png](img_3.png)
#### These ports should be exposed otherwise nginx won’t work.
![img_4.png](img_4.png)

# Then in virtual machine run these commands:
```bash 
sudo dnf install git 
git clone https://gitlab.com/kdg-ti/infrastructure-3/2024-25/acs201/liza-kolosova.git #(or copy the zip) 
cd liza-kolosova
sudo ./prepare.sh
```
# Scripts:
## prepare.sh
##### This script installs Docker and Docker Compose on the system, ensures the Docker service is running, and stores secrets for database. Then it collects DuckDNS token, subdomain, and email address for SSL certificate and saves this information in a .env file. If an SSL certificate script is present, it runs that to secure domain. Next, it adds user to the Docker group so you can use Docker without needing sudo, and builds and starts application containers.
```bash 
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
```
## obtain-certificate
##### This script automates the process of obtaining a free SSL certificate for DuckDNS domain using Let’s Encrypt and Docker. It loads DuckDNS credentials from a .env file and creates a configuration file for authentication. The script then runs Certbot inside a Docker container, which requests and saves the SSL certificate for specified subdomain using the DNS challenge method. After successfully obtaining the certificate, it ensures your Nginx server has the recommended SSL configuration files by downloading them if they’re missing. Finally, if your Nginx container (lk_nginx) is running, the script restarts it so it can immediately use the new certificate, keeping your site secure and up to date.
```bash 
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
  --email "$LETSENCRYPT_EMAIL" \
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

if docker ps | grep -q lk_nginx; then
  echo "Restarting nginx container..."
  docker compose restart lk_nginx
fi
```
# Dockerfiles
## Certbot 
##### This Dockerfile uses the official Certbot image as a base and installs the certbot-dns-duckdns plugin via pip. The plugin enables Certbot to automatically complete the DNS-01 challenge for DuckDNS domains by updating the necessary DNS TXT records through the DuckDNS API, allowing to obtain SSL certificates for DuckDNS-managed subdomains without manual intervention.
```bash
FROM certbot/certbot
RUN pip install certbot-dns-duckdns
```
## Backend
##### In the first stage, it uses the gradle:8.7-jdk17 image to compile the application. It sets the working directory to /app, copies the project files into the container and runs the Gradle build process.

##### In the second (runtime) stage, it uses the lightweight eclipse-temurin:21-jre image, which contains only the Java 21 runtime environment. It sets the working directory to /app, copies the built JAR file, and sets the container’s entrypoint to run the application using java -jar app.jar.
```bash
# Build stage
FROM gradle:8.7-jdk17 AS lkbuild
WORKDIR /app
COPY --chown=gradle:gradle .. .
RUN gradle build -x test --no-daemon

# Runtime stage
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=lkbuild /app/build/libs/*.jar app.jar
ENTRYPOINT ["java", "-jar", "app.jar"]
```