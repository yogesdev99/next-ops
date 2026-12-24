#!/usr/bin/env bash
set -euo pipefail

# Reference bootstrap for NextOps PostgreSQL database (IaaS VM option)
# For PaaS, use Azure Database for PostgreSQL - Flexible Server instead.
sudo apt-get update -y
sudo apt-get install -y postgresql postgresql-contrib git

git clone https://github.com/devopsinsiders/nextops-database.git /opt/nextops-database || true

sudo systemctl enable postgresql
sudo systemctl start postgresql

echo "Database scripts ready at /opt/nextops-database:"
echo "  1) 01-extensions.sql  (enables pgcrypto)"
echo "  2) 02-telemetry.sql   (creates telemetry & alarms tables)"
