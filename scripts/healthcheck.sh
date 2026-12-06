#!/usr/bin/env bash
set -euo pipefail

echo "=== Docker Services ==="
docker compose ps

echo "=== n8n Liveness Check ==="
wget -qO- --timeout=3 http://127.0.0.1:5678/healthz && echo ""

echo "=== Memory & Disk ==="
free -h || vm_stat
df -h /
