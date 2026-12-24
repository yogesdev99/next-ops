#!/usr/bin/env bash
set -euo pipefail

# Bootstrap Ubuntu VM for NextOps Industrial Frontend (Node.js 20 LTS + Nginx)
sudo apt-get update -y
sudo apt-get install -y curl git nginx

curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs

node -v
npm -v

sudo systemctl enable nginx
sudo systemctl start nginx
echo "Frontend VM ready. Configure /etc/nginx/sites-available/nextops and run azure-pipelines.yml."
