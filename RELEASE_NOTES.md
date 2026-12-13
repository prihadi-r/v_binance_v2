## v18.2.10.6.0 — Binance Scanner terkompilasi

Image Docker Odoo 18.2 dengan modul `v_binance` yang sudah dikompilasi Cython.

**Aset**

| Berkas | Isi |
|---|---|
| `v_binance-18.2.10.6.0.tar.gz` | image `v_binance:18.2.10.6.0` (docker load) |
| `v_binance-18.2.10.6.0-deploy.tar.gz` | compose + skrip + dokumentasi |
| `SHA256SUMS` | checksum kedua aset |

**Pasang**

```bash
sha256sum -c SHA256SUMS
docker load -i v_binance-18.2.10.6.0.tar.gz
tar xzf v_binance-18.2.10.6.0-deploy.tar.gz
cd v_binance-18.2.10.6.0 && cp .env.example .env && ./scripts/setup.sh && ./scripts/init.sh
```

**Catatan**

- Arsitektur `linux/amd64`, CPython 3.12.3; image memakai basis resmi `odoo:18.0`.
- Tidak ada `.py` modul maupun `.pyc` di dalam image — buktikan dengan
  `./scripts/verify-image.sh`.
- Data tersimpan di volume `db-data` dan `odoo-data`; `make backup` sebelum upgrade.
