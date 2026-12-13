#!/usr/bin/env bash
# Dump database + filestore ke ./backups
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck disable=SC1091
set -a; . ./.env; set +a
stamp="$(date +%Y%m%d-%H%M%S)"
mkdir -p backups

docker compose exec -T db pg_dump -U "$DB_USER" -d "$DB_NAME" | gzip > "backups/db-${stamp}.dump.gz"
docker compose run --rm -T web tar czf - -C /var/lib/odoo filestore > "backups/filestore-${stamp}.tar.gz"
echo "-> backups/db-${stamp}.dump.gz"
echo "-> backups/filestore-${stamp}.tar.gz"
