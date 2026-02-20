#!/bin/bash
LOG_FILE="/var/log/user_data.log"
exec > >(tee -a $LOG_FILE /var/log/cloud-init-output.log) 2>&1

echo "User data script has started!"

set -euo pipefail

# Update & install prerequisites
sudo apt-get update -y
sudo apt-get install -y ca-certificates curl gnupg lsb-release

# Add Docker's official GPG key
sudo mkdir -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# Add Docker repo
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Update and install only valid Docker packages
sudo apt-get update -y
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin

# Enable Docker service
sudo systemctl enable docker
sudo systemctl start docker

# Setup application directory
echo "Setting up application directory..."
mkdir -p /home/ubuntu/app
sudo chown -R ubuntu:ubuntu /home/ubuntu/app
cd /home/ubuntu/app

#create index.html file
cat <<_HTML_CONTENT_ > index.html
${html_content}
_HTML_CONTENT_

#create Dockerfile
cat <<EOF > Dockerfile
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
EOF

#build image
docker build -t greenharvest-app:v1 .

# Run container
docker rm -f nginx-container || true
docker run -d \
    --restart unless-stopped \
    --name nginx-container \
    -p 80:80 \
    greenharvest-app:v1


echo "User data script finished!"
