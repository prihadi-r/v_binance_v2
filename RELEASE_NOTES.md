## v18.2.10.7.0 — Lisensi + dokumentasi

Image Docker Odoo 18.2 dengan modul `v_binance` yang sudah dikompilasi Cython.
Modul tidak berubah dari 18.2.10.6.0; yang diperbarui adalah lisensi dan
dokumentasi.

**Baru**

- Lisensi: **pemakaian pribadi gratis**, tetapi **modifikasi dan pemakaian
  komersial memerlukan izin** tertulis dari pemilik. Manifest modul:
  `Other proprietary`.
- `USER_GUIDE.md`: struktur menu, arti kolom, syarat sinyal, backfill, Telegram,
  jadwal cron, dan tabel troubleshooting.
- README: bagian *Struktur menu* dan galeri **enam** tangkapan layar.

**Aset**

| Berkas | Isi |
|---|---|
| `v_binance-18.2.10.7.0.tar.gz` | image `v_binance:18.2.10.7.0` (docker load) |
| `v_binance-18.2.10.7.0-deploy.tar.gz` | compose + skrip + dokumentasi |
| `SHA256SUMS` | checksum kedua aset |

**Pasang**

```bash
sha256sum -c SHA256SUMS
docker load -i v_binance-18.2.10.7.0.tar.gz
tar xzf v_binance-18.2.10.7.0-deploy.tar.gz
cd v_binance-18.2.10.7.0 && cp .env.example .env && ./scripts/setup.sh && ./scripts/init.sh
```

**Catatan**

- Arsitektur `linux/amd64`, CPython 3.12.3; basis resmi `odoo:18.0`.
- Tidak ada `.py` modul maupun `.pyc` di dalam image — buktikan dengan
  `./scripts/verify-image.sh`.
- Pemakaian komersial atau modifikasi: hubungi pemilik untuk izin.
