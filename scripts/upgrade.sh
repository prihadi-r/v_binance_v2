#!/usr/bin/env bash
# Backup, upgrade modul, restart.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck disable=SC1091
set -a; . ./.env; set +a

./scripts/backup.sh
echo "-> menghentikan web"
docker compose stop web
echo "-> upgrade modul v_binance"
docker compose run --rm -T web odoo -d "$DB_NAME" -u v_binance --stop-after-init
echo "-> menyalakan web"
docker compose up -d web
