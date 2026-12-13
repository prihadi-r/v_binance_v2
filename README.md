# v_binance — Binance Scanner untuk Odoo 18.2 (rilis terkompilasi)

> Sinyal 15M, sinyal kuat 1D + konfirmasi 4H, dan peringkat tren 7 hari — di dalam Odoo.

Repositori ini adalah **kanal rilis v2**: produk dikirim sebagai **image Docker
terkompilasi**. Seluruh modul Python sudah menjadi ekstensi native (`.so`);
**tidak ada berkas `.py` modul** di dalam image (hanya `__manifest__.py` yang
dibaca Odoo sebagai data) dan **tidak ada `.pyc`**.

![Odoo](https://img.shields.io/badge/Odoo-18.2-714B67?style=for-the-badge&logo=odoo&logoColor=white)
![Python](https://img.shields.io/badge/CPython-3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Release](https://img.shields.io/badge/Release-18.2.10.6.0-success?style=for-the-badge)
![License](https://img.shields.io/badge/License-LGPL--3-blue?style=for-the-badge)

---

## Rilis 18.2.10.6.0

| | |
|---|---|
| Image | `v_binance:18.2.10.6.0` (basis `odoo:18.0`) |
| Modul | 19 ekstensi `.so`, 0 `.py` modul, 0 `.pyc` |
| Arsitektur | `linux/amd64`, CPython 3.12.3 (Debian bookworm) |
| Aset rilis | `v_binance-18.2.10.6.0.tar.gz` (image), `…-deploy.tar.gz` (compose + skrip), `SHA256SUMS` |

Instalasi tiga langkah:

```bash
docker load -i v_binance-18.2.10.6.0.tar.gz
tar xzf v_binance-18.2.10.6.0-deploy.tar.gz
cd v_binance-18.2.10.6.0 && cp .env.example .env && ./scripts/setup.sh && ./scripts/init.sh
```

Buka `http://localhost:8069`. Panduan lengkap: **[DEPLOYMENT.md](DEPLOYMENT.md)**.

---

## Fitur

- **Dashboard 15M** — 5 bullish + 5 bearish dari candle 15M terakhir; candle
  pemicu harus searah, peringkat ADX, jumlah per arah bisa diatur.
- **Dashboard Sinyal Kuat** — 5 uptrend + 5 downtrend dari **3 candle harian
  searah** yang dikonfirmasi **4H**.
- **Peringkat Tren 7 Hari** — 50 naik + 50 turun, token saham/ETF dibuang.
- **Notifikasi Telegram** — satu pesan BULLISH/BEARISH untuk entri baru.
- **Universe spot + perpetual** (522 kontrak USDT); bearish hanya aset perpetual.
- **Tanpa repaint** — hanya candle yang sudah close.
- **21 parameter** dibuat otomatis saat instalasi; tidak ada record manual.

Semua aturan dan angka indikator identik dengan versi Python: paritas diuji
nilai per nilai (MACD, DMI/ADX, evaluasi sinyal, kalender candle).

## Tangkapan layar

| Dashboard 15M | Sinyal kuat |
|---|---|
| ![15M](screenshots/dashboard-15m.png) | ![Sinyal kuat](screenshots/sinyal-kuat.png) |

## Struktur repositori

```
.
├── docker-compose.yml        stack Odoo + PostgreSQL
├── .env.example              DB_NAME, DB_PASSWORD, ODOO_PORT, ADMIN_PASSWD
├── Makefile                  setup / init / up / down / logs / health / verify / backup / upgrade
├── scripts/
│   ├── setup.sh              muat image, siapkan .env, nyalakan db + web
│   ├── init.sh               buat database, pasang modul, set password admin
│   ├── healthcheck.sh        status container, HTTP /web/health, status modul
│   ├── verify-image.sh       buktikan image tanpa .py/.pyc
│   ├── backup.sh             pg_dump + filestore ke ./backups
│   └── upgrade.sh            backup, -u v_binance, restart
├── docs/CYTHON.md            catatan teknis artefak terkompilasi
└── screenshots/
```

`make` menampilkan semua target.

## Verifikasi artefak

```bash
make verify        # hanya __manifest__.py + 19 .so, 0 .pyc
make health        # container sehat, /web/health 200, modul 'installed'
```

## Lisensi

Modul dilisensikan [GNU LGPL-3.0](LICENSE). Karena yang disebarkan adalah
object code, kode sumber tersedia atas permintaan.
