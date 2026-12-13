# Changelog

## 18.2.10.6.0 — 2025-12-13

Rilis pertama kanal v2: image Docker terkompilasi.

- Modul dikompilasi Cython: 19 ekstensi `.so` (16 modul `models/`, `hooks`,
  `__init__` akar dan `models`), 0 berkas `.py` modul, 0 `.pyc`.
- Paritas angka identik dengan versi Python (MACD, DMI/ADX, `candle_series`,
  `evaluate_at`, `pick_fast`, kalender candle).
- Image `v_binance:18.2.10.6.0` (basis `odoo:18.0`, CPython 3.12.3).
- Tooling deploy: compose, setup/init/health/verify/backup/upgrade.
- `verify-image.sh` membuktikan tidak ada sumber Python di image.
