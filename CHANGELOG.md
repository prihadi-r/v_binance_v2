# Changelog

## 18.2.10.8.0 — 2026-12-13

Parabolic SAR, Sinyal Kuat 15M, dan dokumentasi hukum.

**Modul**

- **Parabolic SAR** (step 0.02, maks 0.2) dihitung untuk setiap seri candle dan
  tersedia di `evaluate_at` sebagai `sar`/`sar_trend`.
- **Sinyal Kuat 15M**: sinyal 15M yang **SAR 5M, 15M, dan 1H-nya semuanya searah**
  dengan arah sinyal. Untuk tiap arah diperiksa hingga 24 kandidat teratas (ADX).
- Field baru `v_binance.fast`: `kind`, `sar`, `sar_5m`, `sar_15m`, `sar_1h`,
  `sar_aligned`. Snapshot per candle menyimpan dua daftar: 15M biasa dan Sinyal
  Kuat 15M.
- **Dashboard 15M** menjadi empat panel: 5+5 Kuat 15M (SAR sejalan) di atas,
  5+5 sinyal 15M biasa di bawah. Menu baru **Analisis ▸ Sinyal Kuat 15M**,
  filter **SAR 5M/15M/1H Sejalan**, dan kolom SAR di list 15M.
- Parameter baru `v_binance.fast_sar_checks` (bawaan 24); total **22 parameter**
  dibuat otomatis. Migrasi `18.2.10.8.0` menyemai parameter tanpa menimpa nilai
  pengguna; baris lama otomatis menjadi `kind = fast`.
- **59 test** lulus (SAR naik/turun/pembalikan, keselarasan 3 timeframe,
  penyaringan sinyal kuat, snapshot, dan panel dashboard).

**Image**

- `v_binance:18.2.10.8.0` (basis `odoo:18.0`, CPython 3.12.3, Ubuntu 24.04,
  glibc 2.39), tetap **19 ekstensi `.so`**, 0 `.py` modul, 0 `.pyc`.
- Manifest modul di dalam image memakai `18.0.10.8.0` agar diterima serie
  `odoo:18.0`; label rilis aplikasi tetap `18.2.10.8.0`.

**Dokumentasi**

- **DISCLOSURE.md** ditambahkan: tujuan edukasi/analisis, pernyataan bukan
  ajakan berinvestasi, uraian risiko, pelepasan tanggung jawab pihak ketiga,
  ganti rugi, dan tanpa garansi.
- **README**: peringatan `[!WARNING]` di awal halaman, bagian *Penafian*, versi
  rilis baru, fitur SAR/Sinyal Kuat 15M, dan struktur menu.
- **USER_GUIDE.md** disinkronkan: kolom SAR, aturan Sinyal Kuat 15M, arti toggle
  *SAR Sejalan*, dan troubleshooting snapshot lama.
- `docs/CYTHON.md`: catatan platform diperbaiki (Ubuntu 24.04/glibc 2.39).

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
