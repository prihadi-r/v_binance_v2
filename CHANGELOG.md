# Changelog

## Belum dirilis

Dokumentasi hukum; modul dan image tidak berubah.

- **DISCLOSURE.md** ditambahkan: tujuan aplikasi (edukasi dan analisis teknis),
  pernyataan bukan ajakan berinvestasi, uraian risiko yang menjadi tanggungan
  pemakai, pelepasan tanggung jawab terhadap pihak ketiga, ganti rugi, tanpa
  garansi, dan batas yang tidak dapat dilepaskan menurut hukum.
- **README**: peringatan `[!WARNING]` di awal halaman dan bagian *Penafian*
  sebelum *Lisensi*, keduanya menautkan `DISCLOSURE.md`.
- Sisa baris `EOF` di akhir README dihapus.

## 18.2.10.7.0 — 2025-12-13

Perubahan lisensi dan dokumentasi; modul tidak berubah.

- **Lisensi**: pemakaian pribadi gratis; modifikasi, karya turunan, distribusi
  ulang, dan pemakaian komersial memerlukan izin tertulis dari pemilik.
  Manifest modul memakai `Other proprietary`.
- **USER_GUIDE.md** ditambahkan: struktur menu, arti tiap kolom dashboard,
  syarat sinyal, backfill, Telegram, jadwal cron, dan troubleshooting.
- **README**: bagian *Struktur menu* (pohon navigasi Binance) dan galeri enam
  tangkapan layar.
- Image `v_binance:18.2.10.7.0` (basis `odoo:18.0`, CPython 3.12.3).

## 18.2.10.6.0 — 2025-12-13

Rilis pertama kanal v2: image Docker terkompilasi.

- Modul dikompilasi Cython: 19 ekstensi `.so` (16 modul `models/`, `hooks`,
  `__init__` akar dan `models`), 0 berkas `.py` modul, 0 `.pyc`.
- Paritas angka identik dengan versi Python (MACD, DMI/ADX, `candle_series`,
  `evaluate_at`, `pick_fast`, kalender candle).
- Image `v_binance:18.2.10.6.0` (basis `odoo:18.0`, CPython 3.12.3).
- Tooling deploy: compose, setup/init/health/verify/backup/upgrade.
- `verify-image.sh` membuktikan tidak ada sumber Python di image.
