#!/usr/bin/env bash
# Ringkasan cepat status stack.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck disable=SC1091
set -a; . ./.env; set +a
port="${ODOO_PORT:-8069}"

docker compose ps
echo
printf "HTTP  /web/health : "
curl -fsS -o /dev/null -w "%{http_code}\n" "http://localhost:${port}/web/health" || echo "TIDAK MERESPONS"
printf "modul terpasang   : "
docker compose exec -T db psql -U "$DB_USER" -d "$DB_NAME" -tAc \
  "select state from ir_module_module where name='v_binance'" 2>/dev/null || echo "?"
