#!/usr/bin/env bash
# Muat image (bila belum ada), siapkan .env, nyalakan database.
set -euo pipefail
cd "$(dirname "$0")/.."

IMAGE="v_binance:18.2.10.6.0"

if [[ ! -f .env ]]; then
    cp .env.example .env
    echo "-> .env dibuat dari .env.example; ubah DB_PASSWORD dan ADMIN_PASSWD."
fi

if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
    tarball="$(ls -1 v_binance-18.2.10.6.0*.tar.gz 2>/dev/null | head -1 || true)"
    [[ -n "$tarball" ]] || { echo "ERROR: $IMAGE belum ada dan tarball image tidak ditemukan." >&2; exit 1; }
    echo "-> memuat image dari $tarball (beberapa menit)"
    docker load -i "$tarball"
fi

# shellcheck disable=SC1091
set -a; . ./.env; set +a
docker compose up -d db
echo "-> menunggu PostgreSQL siap"
for _ in $(seq 1 60); do
    status="$(docker compose ps db --format '{{.Health}}' 2>/dev/null || true)"
    [[ "$status" == "healthy" ]] && break
    sleep 2
done
docker compose up -d web
echo "-> selesai. Lanjutkan dengan: ./scripts/init.sh"
