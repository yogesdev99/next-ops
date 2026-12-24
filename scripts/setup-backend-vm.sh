#!/usr/bin/env bash
set -euo pipefail

# Bootstrap Ubuntu VM for NextOps Telemetry Query Service (FastAPI on port 8000)
sudo apt-get update -y
sudo apt-get install -y python3 python3-venv python3-pip git

git clone https://github.com/devopsinsiders/nextops-query-service.git /opt/nextops-query-service || true
cd /opt/nextops-query-service

python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt

echo "Set DATABASE_URL in .env, then start with:"
echo "uvicorn main:app --host 0.0.0.0 --port 8000"
