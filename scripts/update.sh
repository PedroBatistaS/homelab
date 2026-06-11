#!/usr/bin/env bash
# =============================================================
#  update.sh — Pull latest images and recreate containers
#  Usage: ./scripts/update.sh
# =============================================================
set -euo pipefail

HOMELAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${HOMELAB_DIR}"

echo "[1/3] Pulling latest images..."
docker compose pull

echo "[2/3] Recreating containers..."
docker compose up -d

echo "[3/3] Cleaning old images..."
docker image prune -f

docker compose ps
