# Panduan Deployment

## Prasyarat

- Docker 24+ dengan Compose v2
- 4 GB RAM dan 8 GB disk kosong (image ±2,9 GB)
- Port 8069 bebas

## 1. Muat image

```bash
docker load -i v_binance-18.2.10.6.0.tar.gz
docker image inspect v_binance:18.2.10.6.0 --format '{{.Id}}'
```

## 2. Siapkan konfigurasi

```bash
cp .env.example .env
# ubah DB_PASSWORD dan ADMIN_PASSWD
```

| Variabel | Arti |
|---|---|
| `DB_NAME` | nama database Odoo |
| `DB_USER` / `DB_PASSWORD` | kredensial PostgreSQL |
| `ODOO_PORT` | port web (default 8069) |
| `ADMIN_PASSWD` | password akun `admin` |

## 3. Jalankan

```bash
./scripts/setup.sh    # nyalakan db + web
./scripts/init.sh     # buat database, pasang modul v_binance, set password admin
```

`init.sh` memakai `-i v_binance` sehingga modul terpasang pada database baru.
Bila database sudah ada dan modul sudah terpasang, gunakan `make upgrade`.

## 4. Periksa

```bash
make ps
make health
make verify
```

`make health` menampilkan status container, kode `/web/health`, dan status modul
(`installed`).

## 5. Setelah terpasang

Buka **Binance ▸ Konfigurasi ▸ Backfill**, pilih timeframe, lalu **Jalankan**
agar grafik terisi. Cron bekerja otomatis setelahnya (15 menit untuk scan,
1 menit untuk sinyal 15M).

## Upgrade

```bash
docker load -i v_binance-<versi-baru>.tar.gz
# sesuaikan tag image di docker-compose.yml
make upgrade
```

`upgrade.sh` menjalankan backup lebih dulu, lalu `-u v_binance`.

## Backup dan restore

```bash
make backup     # backups/db-*.dump.gz + backups/filestore-*.tar.gz
```

Restore manual:

```bash
gunzip -c backups/db-XXXX.dump.gz | docker compose exec -T db psql -U odoo -d v_binance
docker compose run --rm -T web tar xzf - -C /var/lib/odoo < backups/filestore-XXXX.tar.gz
```

Hentikan `web` sebelum restore filestore.

## Log dan shell

```bash
make logs
make shell     # Odoo shell (env tersedia)
make psql      # prompt PostgreSQL
```

## Troubleshooting

| Gejala | Sebab | Tindakan |
|---|---|---|
| `docker load` gagal | tarball rusak | cek `sha256sum -c SHA256SUMS` |
| Container web restart terus | database belum siap | tunggu `db` healthy, ulangi `setup.sh` |
| Modul tidak muncul di Apps | database belum di-init | jalankan `./scripts/init.sh` |
| `ImportError … PyInit` | image dijalankan di arsitektur/CPython lain | pakai image resmi rilis ini (amd64, CPython 3.12) |
| `/web/health` 500 | log web | `make logs` |
