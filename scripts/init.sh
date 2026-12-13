#!/usr/bin/env bash
# Buat database dan pasang modul v_binance.
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck disable=SC1091
set -a; . ./.env; set +a

echo "-> memasang modul v_binance pada database $DB_NAME"
docker compose run --rm -T web odoo -d "$DB_NAME" -i v_binance --without-demo=all --stop-after-init

if [[ -n "${ADMIN_PASSWD:-}" ]]; then
    echo "-> mengatur password admin"
    docker compose run --rm -T web odoo shell -d "$DB_NAME" --no-http <<PY
env['res.users'].browse(2).password = ${ADMIN_PASSWD@Q}
env.cr.commit()
PY
fi

docker compose restart web
echo "-> selesai. Buka http://localhost:${ODOO_PORT:-8069} (admin / password di .env)"
