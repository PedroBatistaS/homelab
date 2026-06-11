#!/usr/bin/env bash
# =============================================================
#  backup.sh — Homelab backup
#  Dumps PostgreSQL and archives service data into ./backups
#  Usage:   ./scripts/backup.sh
#  Cron:    0 4 * * 0  /home/pi/homelab/scripts/backup.sh
# =============================================================
set -euo pipefail

HOMELAB_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKUP_DIR="${HOMELAB_DIR}/backups"
STAMP="$(date +%Y%m%d-%H%M%S)"

mkdir -p "${BACKUP_DIR}"

# Load env for DB credentials
source "${HOMELAB_DIR}/.env"

echo "[1/3] Dumping PostgreSQL..."
docker exec postgres pg_dump -U "${POSTGRES_USER}" "${POSTGRES_DB}" \
  > "${BACKUP_DIR}/postgres-${STAMP}.sql"

echo "[2/3] Archiving service data (n8n, grafana, vaultwarden, adguard)..."
tar -czf "${BACKUP_DIR}/data-${STAMP}.tar.gz" \
  -C "${HOMELAB_DIR}" \
  data/n8n data/grafana data/vaultwarden data/adguard/conf

echo "[3/3] Pruning backups older than 30 days..."
find "${BACKUP_DIR}" -type f -mtime +30 -delete

echo "Done: ${BACKUP_DIR}"
ls -lh "${BACKUP_DIR}" | tail -n 5
