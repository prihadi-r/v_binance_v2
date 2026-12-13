# v_binance — Binance Scanner untuk Odoo 18.2 (rilis terkompilasi)

> [!WARNING]
> **Bukan ajakan berinvestasi.** Aplikasi ini adalah alat **edukasi dan analisis
> teknis**, bukan rekomendasi atau nasihat keuangan. Sinyalnya keluaran
> perhitungan dari harga masa lalu dan bisa salah. Seluruh keputusan dan risiko
> transaksi berada pada pengguna — termasuk risiko pihak ketiga yang memakai
> aplikasi ini. Pembuat aplikasi tidak bertanggung jawab atas kerugian apa pun
> yang timbul dari pemakaian aplikasi. Baca selengkapnya:
> **[DISCLOSURE.md](DISCLOSURE.md)**.

> Sinyal 15M + Sinyal Kuat 15M (SAR 5M/15M/1H), sinyal kuat 1D + konfirmasi 4H,
> dan peringkat tren 7 hari — di dalam Odoo.


![Odoo](https://img.shields.io/badge/Odoo-18.2-714B67?style=for-the-badge&logo=odoo&logoColor=white)
![Python](https://img.shields.io/badge/CPython-3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Release](https://img.shields.io/badge/Release-18.2.10.8.0-success?style=for-the-badge)
![License](https://img.shields.io/badge/License-Personal%20free%20%C2%B7%20Commercial%20%26%20changes%20need%20approval-orange?style=for-the-badge)

---

## Rilis 18.2.10.8.0

| | |
|---|---|
| Image | `v_binance:18.2.10.8.0` (basis `odoo:18.0`) |
| Manifest modul | `18.0.10.8.0` — disesuaikan ke serie Odoo image; rilis aplikasi tetap `18.2.10.8.0` |
| Modul | 19 ekstensi `.so`, 0 `.py` modul, 0 `.pyc` |
| Arsitektur | `linux/amd64`, CPython 3.12.3 (Ubuntu 24.04, glibc 2.39) |
| Lisensi | pemakaian pribadi gratis; modifikasi & komersial perlu izin |
| Aset rilis | image (`…tar.gz`), bundel deploy (`…-deploy.tar.gz`), `SHA256SUMS` |

Instalasi tiga langkah:

```bash
docker load -i v_binance-18.2.10.8.0.tar.gz
tar xzf v_binance-18.2.10.8.0-deploy.tar.gz
cd v_binance-18.2.10.8.0 && cp .env.example .env && ./scripts/setup.sh && ./scripts/init.sh
```

Buka `http://localhost:8069`. Panduan lengkap: **[DEPLOYMENT.md](DEPLOYMENT.md)** ·
Panduan pemakaian: **[USER_GUIDE.md](USER_GUIDE.md)**

> **Catatan versi.** Image memakai basis resmi `odoo:18.0`. Odoo menolak manifest
> dengan serie berbeda, jadi manifest modul di dalam image ditulis
> `18.0.10.8.0`; nomor rilis aplikasi tetap **18.2.10.8.0** (label
> `V_BINANCE_VERSION`). Isi modul sama dengan rilis 18.2.10.8.0.

---

## Tangkapan layar

| Dashboard (tren & peringkat) | Dashboard 15M |
|---|---|
| ![Dashboard](screenshots/dashboard.png) | ![Dashboard 15M](screenshots/dashboard-15m.png) |

| Dashboard Sinyal Kuat | Peringkat Tren 7 Hari |
|---|---|
| ![Sinyal kuat](screenshots/sinyal-kuat.png) | ![Tren 7 hari](screenshots/tren-7-hari.png) |

| Daftar sinyal per simbol | Konfigurasi timeframe |
|---|---|
| ![Sinyal](screenshots/sinyal.png) | ![Timeframe](screenshots/timeframe.png) |

---

## Struktur menu

Setelah modul terpasang, menu **Binance** muncul di menu utama Odoo:

```
Binance
├── Dashboard                     grafik tren, peringkat 50/50, MACD %, scan terakhir
├── Dashboard Sinyal Kuat         5 uptrend + 5 downtrend (3 candle harian + konfirmasi 4H)
├── Dashboard 15M                 5+5 Kuat 15M (SAR) & 5+5 sinyal 15M biasa
├── Sinyal                        daftar hasil scan (list / graph / pivot)
├── Analisis
│   ├── MACD % Top 5              lima koin dengan MACD % paling ekstrem (1D)
│   ├── Tren 7 Hari — Naik        grafik peringkat kenaikan 7 hari
│   ├── Tren 7 Hari — Turun       grafik peringkat penurunan 7 hari
│   ├── Peringkat Tren 7 Hari     tabel 50 naik + 50 turun
│   ├── Semua Sinyal Kuat         seluruh baris snapshot sinyal kuat
│   ├── Semua Sinyal 15M          seluruh baris snapshot 15M
│   ├── Sinyal Kuat 15M           sinyal 15M dengan SAR 5M/15M/1H searah
│   └── Nilai MACD % per Simbol   pivot nilai indikator per koin
├── Scan                          riwayat per candle + tombol Scan Ulang
├── Simbol                        master koin, harga terakhir, perubahan 7 hari
└── Konfigurasi                   (khusus grup Manager)
    ├── Timeframe                 ambang per TF, Scan Sekarang, Backfill
    ├── Backfill                  wizard isi data historis
    └── Pengaturan Binance        mode sinyal, universe, 15M, tren, Telegram
```

Hak akses: grup **Binance / User** melihat semua dashboard dan daftar;
**Binance / Manager** mendapat menu Konfigurasi.

Penjelasan tiap kolom, arti ADX/DI/histogram, dan cara mengatasi sinyal yang
tidak muncul ada di **[USER_GUIDE.md](USER_GUIDE.md)**.

---

## Fitur

- **Dashboard 15M** — 5 bullish + 5 bearish dari candle 15M terakhir; candle
  pemicu harus searah, peringkat ADX, jumlah per arah bisa diatur.
- **Sinyal Kuat 15M (Parabolic SAR)** — sinyal 15M yang **SAR 5M, 15M, dan 1H-nya
  semuanya searah**. Dashboard menampilkan 4 panel: 5+5 Kuat 15M di atas, 5+5
  sinyal 15M biasa di bawah; daftarnya juga ada di **Analisis ▸ Sinyal Kuat 15M**.
- **Dashboard Sinyal Kuat** — 5 uptrend + 5 downtrend dari **3 candle harian
  searah** yang dikonfirmasi **4H**.
- **Peringkat Tren 7 Hari** — 50 naik + 50 turun, token saham/ETF dibuang.
- **Notifikasi Telegram** — satu pesan BULLISH/BEARISH untuk entri baru.
- **Universe spot + perpetual** (522 kontrak USDT); bearish hanya aset perpetual.
- **Tanpa repaint** — hanya candle yang sudah close.
- **22 parameter** dibuat otomatis saat instalasi; tidak ada record manual.

Semua aturan dan angka indikator identik dengan versi Python: paritas diuji
nilai per nilai (MACD, DMI/ADX, Parabolic SAR, evaluasi sinyal, kalender candle).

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
├── USER_GUIDE.md             panduan pemakaian (menu, kolom, troubleshooting)
├── DEPLOYMENT.md             langkah instalasi, upgrade, backup
└── screenshots/
```

`make` menampilkan semua target.

## Verifikasi artefak

```bash
make verify        # hanya __manifest__.py + 19 .so, 0 .pyc
make health        # container sehat, /web/health 200, modul 'installed'
```

## Penafian

Aplikasi ini disediakan untuk **edukasi dan analisis**, bukan sebagai ajakan
berinvestasi. Tidak ada bagian dari dashboard, sinyal, atau notifikasi yang
merupakan rekomendasi atau nasihat keuangan.

Pembuat aplikasi tidak bertanggung jawab atas kerugian yang timbul dari
keputusan pengguna maupun pihak ketiga yang memakai aplikasi ini. Risiko pasar,
likuidasi, kesalahan konfigurasi, penyalahgunaan kunci API, dan gangguan layanan
Binance sepenuhnya menjadi tanggung jawab pemakai.

Ketentuan lengkap: **[DISCLOSURE.md](DISCLOSURE.md)**.

## Lisensi

**Pemakaian pribadi gratis.** Modifikasi, karya turunan, distribusi ulang, dan
pemakaian komersial memerlukan izin tertulis dari pemilik. Rilis ini berupa
object code; tidak ada kode sumber yang disertakan.

Ketentuan lengkap: [LICENSE](LICENSE).
