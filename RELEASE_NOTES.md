## v18.2.10.8.0 — Parabolic SAR + Sinyal Kuat 15M

Image Docker Odoo 18.2 dengan modul `v_binance` yang sudah dikompilasi Cython
(tanpa sumber Python). Rilis ini menambah **Parabolic SAR** dan **Sinyal Kuat
15M**.

**Baru**

- **Parabolic SAR** (step 0.02, maks 0.2) dihitung untuk setiap seri candle;
  kolom **Nilai SAR 15M** dan arah **SAR 5M / 15M / 1H** tampil di daftar 15M.
- **Sinyal Kuat 15M**: sinyal 15M yang **SAR 5M, 15M, dan 1H-nya semuanya
  searah** dengan arah sinyal. Dashboard 15M kini punya empat panel: 5+5 Kuat
  15M di atas, 5+5 sinyal 15M biasa di bawah.
- Menu baru **Analisis ▸ Sinyal Kuat 15M**, filter **SAR 5M/15M/1H Sejalan**,
  dan parameter **Maks Koin Diperiksa SAR** (bawaan 24).
- Field baru ditambahkan dengan aman saat upgrade: baris snapshot lama otomatis
  menjadi `kind = fast`. Parameter `fast_sar_checks` memakai default **24** dan
  tersemai saat instalasi baru atau ketika Pengaturan Binance disimpan.
- 59 test modul lulus (SAR, keselarasan 3 timeframe, penyaringan sinyal kuat,
  snapshot, panel dashboard).

**Aset**

| Berkas | Isi |
|---|---|
| `v_binance-18.2.10.8.0.tar.gz` | image `v_binance:18.2.10.8.0` (docker load) |
| `v_binance-18.2.10.8.0-deploy.tar.gz` | compose + skrip + dokumentasi |
| `SHA256SUMS` | checksum kedua aset |

**Pasang baru**

```bash
sha256sum -c SHA256SUMS
docker load -i v_binance-18.2.10.8.0.tar.gz
tar xzf v_binance-18.2.10.8.0-deploy.tar.gz
cd v_binance-18.2.10.8.0 && cp .env.example .env && ./scripts/setup.sh && ./scripts/init.sh
```

**Upgrade dari 18.2.10.7.0**

```bash
docker load -i v_binance-18.2.10.8.0.tar.gz
# ubah tag image di docker-compose.yml menjadi v_binance:18.2.10.8.0
make upgrade     # backup, -u v_binance, restart
```

Setelah upgrade, snapshot 15M yang lama belum punya nilai SAR. Klik
**Konfigurasi ▸ Pengaturan Binance ▸ Hitung Ulang 15M** atau tunggu candle 15M
berikutnya. Panel Kuat 15M boleh kosong bila belum ada koin yang ketiga
timeframe-nya searah — itu normal.

**Catatan**

- Arsitektur `linux/amd64`, CPython 3.12.3, Ubuntu 24.04 (glibc 2.39); basis
  resmi `odoo:18.0`.
- **Manifest modul `18.0.10.8.0`.** Odoo menolak manifest dengan serie berbeda,
  jadi manifest di dalam image disesuaikan ke serie `odoo:18.0`; nomor rilis
  aplikasi tetap **18.2.10.8.0** (`V_BINANCE_VERSION`).
- 19 ekstensi `.so`, 0 berkas `.py` modul, 0 `.pyc` — buktikan dengan
  `./scripts/verify-image.sh`.
- Pemakaian komersial atau modifikasi: hubungi pemilik untuk izin.
