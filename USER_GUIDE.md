# Panduan Pengguna — Binance Scanner untuk Odoo

Panduan ini untuk **pemakai** aplikasi: cara membaca dashboard, mengatur ambang,
dan mengatasi sinyal yang tidak muncul. Untuk memasang atau mengembangkan modul,
lihat [`README.md`](README.md).

> Versi dokumen: **18.2.10.8.0** · Odoo 18.2 · Bahasa Indonesia
>
> Modul ini dipasang dari image Docker terkompilasi (tanpa kode sumber Python);
> langkah pemasangan ada di [`DEPLOYMENT.md`](DEPLOYMENT.md). Setelah terpasang,
> pemakaiannya sama persis dengan versi Python.

---

## Daftar isi

1. [Ringkasan 60 detik](#1-ringkasan-60-detik)
2. [Sebelum mulai: hak akses](#2-sebelum-mulai-hak-akses)
3. [Tur menu](#3-tur-menu)
4. [Dashboard 15M](#4-dashboard-15m)
5. [Dashboard Sinyal Kuat 1D + 4H](#5-dashboard-sinyal-kuat-1d--4h)
6. [Peringkat Tren 7 Hari](#6-peringkat-tren-7-hari)
7. [Analisis dan daftar lengkap](#7-analisis-dan-daftar-lengkap)
8. [Scan dan Backfill](#8-scan-dan-backfill)
9. [Pengaturan](#9-pengaturan)
10. [Notifikasi Telegram](#10-notifikasi-telegram)
11. [Jadwal otomatis](#11-jadwal-otomatis)
12. [Istilah dan rumus](#12-istilah-dan-rumus)
13. [Mengatasi masalah](#13-mengatasi-masalah)
14. [Praktik aman](#14-praktik-aman)
15. [Lampiran: parameter](#15-lampiran-parameter)

---

## 1. Ringkasan 60 detik

Aplikasi ini menjawab satu pertanyaan: **koin mana yang sedang bergerak searah di
beberapa timeframe sekaligus?**

| Yang Anda buka | Yang Anda dapat |
|---|---|
| **Dashboard 15M** | 5 koin bullish + 5 bearish kuat (SAR 5M/15M/1H searah) dan 5+5 sinyal biasa |
| **Dashboard Sinyal Kuat** | 5 uptrend + 5 downtrend dari 3 candle harian searah, dikonfirmasi 4H |
| **Dashboard** | Tren 7 hari, peringkat 50 naik/turun, MACD top 5 |
| **Analisis** | Daftar lengkap sinyal, peringkat, nilai indikator per simbol |

Semua angka dihitung dari **candle yang sudah close** — tidak ada nilai yang
berubah-ubah selama candle berjalan (tidak repaint).

---

## 2. Sebelum mulai: hak akses

| Grup | Bisa apa |
|---|---|
| **Binance / User** | Melihat semua dashboard, daftar sinyal, simbol, dan scan |
| **Binance / Manager** | Semua di atas **+ menu Konfigurasi** (Timeframe, Backfill, Pengaturan Binance) |

Bila menu **Konfigurasi** tidak terlihat, akun Anda belum masuk grup Manager.
Minta administrator menambahkannya di **Settings ▸ Users & Companies ▸ Users**.

---

## 3. Tur menu

```
Binance
├── Dashboard                    grafik tren, peringkat, MACD top 5, scan terakhir
├── Dashboard Sinyal Kuat        5 uptrend + 5 downtrend (1D + konfirmasi 4H)
├── Dashboard 15M                5 bullish + 5 bearish kuat (SAR) & biasa
├── Sinyal                       daftar hasil scan yang lolos filter, bisa jadi grafik/pivot
├── Analisis
│   ├── MACD % Top 5
│   ├── Tren 7 Hari — Naik / Turun
│   ├── Peringkat Tren 7 Hari
│   ├── Semua Sinyal Kuat
│   ├── Semua Sinyal 15M
│   ├── Sinyal Kuat 15M          (SAR 5M/15M/1H searah)
│   └── Nilai MACD % per Simbol
├── Scan                         riwayat pemindaian per candle + tombol Scan Ulang
├── Simbol                       master koin, harga terakhir, perubahan 7 hari
└── Konfigurasi                  (khusus Manager)
    ├── Timeframe                ambang per timeframe
    ├── Backfill                 isi data historis sampai tanggal tertentu
    └── Pengaturan Binance       sinyal kuat, 15M, tren, endpoint, Telegram
```

---

## 4. Dashboard 15M

### Cara kerjanya

Setiap kali candle 15 menit **selesai** (menit :00, :15, :30, :45), cron memeriksa
seluruh universe dan menyimpan peringkat. Sinyal muncul **≤ 1 menit** setelah candle
close, dan hanya sekali per candle.

### Kolom yang tampil

| Kolom | Arti |
|---|---|
| **Peringkat** | 1–5 (atau sebanyak *Jumlah per Arah 15M*), diurutkan dari ADX tertinggi |
| **Simbol** | Nama pair, mis. `WOOUSDT PERP BULL (ADX 32.80)` |
| **Candle 15M** | Waktu buka candle pemicu (zona waktu Anda) |
| **Perp** | Kontrak perpetual Binance — wajib untuk baris bearish |
| **Perubahan (%)** | `(close − open) / open × 100` pada candle pemicu |
| **ADX** | Kekuatan tren, tanpa arah. Di atas 20 = tren cukup kuat |
| **Histogram** | MACD − signal. Positif = tekanan beli, negatif = tekanan jual |
| **Nilai SAR 15M** | Nilai Parabolic SAR pada candle 15M terakhir (kolom opsional) |
| **SAR 5M / 15M / 1H** | Arah SAR tiap timeframe: `▲ Naik` (SAR di bawah harga) atau `▼ Turun` |
| **SAR Sejalan** | Aktif bila SAR 5M, 15M, dan 1H semuanya searah sinyal → **Sinyal Kuat 15M** |

Kolom tambahan yang bisa diaktifkan lewat ikon kolom: `Jenis`, `Nilai SAR 15M`,
`+DI`, `−DI`, `MACD`, `Simbol`, `Arah`.

### Sinyal Kuat 15M (SAR 5M/15M/1H)

Selain empat syarat sinyal 15M, **Sinyal Kuat 15M** mewajibkan **Parabolic SAR
pada 5M, 15M, dan 1H menunjuk arah yang sama** dengan sinyal:

- bullish: SAR 5M, 15M, dan 1H ketiganya **naik** (harga di atas SAR);
- bearish: ketiganya **turun** (harga di bawah SAR).

Dashboard 15M menampilkan dua baris panel: **5 Bullish/Bearish Kuat 15M** di atas,
lalu **5 Bullish/Bearish 15M** biasa di bawah. Menu **Analisis ▸ Sinyal Kuat 15M**
berisi daftar lengkapnya, dan pencarian punya filter **SAR 5M/15M/1H Sejalan**.

Karena syaratnya lebih ketat, jumlah sinyal kuat bisa **kurang dari 5** — bahkan
kosong — pada candle yang arahnya belum kompak. Untuk tiap arah, modul memeriksa
hingga **24 kandidat teratas** (urut ADX); angka ini diatur lewat *Maks Koin
Diperiksa SAR* di halaman pengaturan.

Toggle **SAR Sejalan** hanyalah status hasil hitung, bukan saklar. Tidak perlu
diklik: nilai itu diisi otomatis saat pemindaian. Jika kolom SAR masih kosong
tepat setelah upgrade, snapshot tersebut dibuat sebelum kode baru aktif — klik
**Konfigurasi ▸ Pengaturan Binance ▸ Hitung Ulang 15M** (atau tunggu candle
15M berikutnya).

### Empat syarat agar koin masuk daftar

**Bullish** — keempatnya harus benar:

1. **ADX ≥ 20** pada 3 bar terakhir, **atau** menembus 20 dari bawah dalam 5 bar terakhir;
2. `+DI > −DI`;
3. histogram MACD **positif**;
4. candle pemicu **hijau** (`close > open`).

**Bearish** — kebalikannya, plus satu syarat tambahan:

1. ADX seperti di atas;
2. `−DI > +DI`;
3. histogram MACD **negatif**;
4. candle pemicu **merah**;
5. koin punya pasar **perpetual**.

Syarat candle (poin 4) mencegah label salah: DI dan MACD bergerak lebih lambat
daripada harga, sehingga tanpa syarat ini koin yang baru berbalik turun masih bisa
dilabeli bullish.

### Kapan daftar kosong

- Candle baru saja close dan **tidak ada** koin yang memenuhi keempat syarat — snapshot
  lama langsung dikosongkan, bukan ditahan 60 menit.
- Cron berhenti: baris lama dicabut setelah **60 menit** (`fast_max_age_minutes`).

### Studi kasus: kenapa WOO tidak muncul (13 Des 2026, 08:00 WIB)

Pertanyaan nyata yang pernah muncul. Datanya:

| Candle | Open | Close | Perubahan |
|---|---|---|---|
| 07:30 | 0.01204 | 0.01223 | +1.58% |
| 07:45 | 0.01223 | 0.01224 | +0.08% |
| **08:00** | **0.01223** | **0.01259** | **+2.94%** |

Metrik WOO saat itu: ADX **32.80**, `+DI` **39.81** > `−DI` **8.28**, histogram
**+0.000061**, perpetual **ya**.

Kesimpulan: WOO **bukan bearish** (candle hijau besar, DI dan histogram sudah bullish),
melainkan **bullish** — tetapi ADX-nya berada di peringkat **7**, sedangkan dashboard
hanya menyimpan 5 baris:

| # | Simbol | ADX |
|---|---|---|
| 1 | TAUSDT | 47.78 |
| 2 | FARTCOINUSDT | 42.77 |
| 3 | LITUSDT | 41.68 |
| 4 | VANAUSDT | 39.33 |
| 5 | UBUSDT | 38.53 |
| 6 | CFXUSDT | 34.28 |
| **7** | **WOOUSDT** | **32.80** |

Label **STRONG SELL** di chart TradingView berasal dari SuperTrend/Parabolic SAR yang
tertinggal beberapa bar. Aplikasi ini **tidak** memakai kedua indikator itu; aturannya
ADX + DI + histogram + warna candle.

**Solusi:** buka **Konfigurasi ▸ Pengaturan Binance**, ubah *Jumlah per Arah 15M*
dari 5 ke 10, klik **Simpan**, lalu **Hitung Ulang 15M**. WOO akan muncul sebagai
`WOOUSDT PERP BULL (ADX 32.80)`.

---

## 5. Dashboard Sinyal Kuat 1D + 4H

Sinyal yang lebih lambat tetapi lebih besar: **tiga candle harian searah**, dikonfirmasi
timeframe 4 jam.

| Syarat | Uptrend | Downtrend |
|---|---|---|
| 3 candle harian terakhir | `G,G,G` | `R,R,R` |
| DI 4H | `+DI > −DI` | `+DI < −DI` |
| Histogram 4H | positif | negatif |
| Pasar | spot atau perpetual | **hanya perpetual** |
| Peringkat | ADX 4H tertinggi | sama |
| Masa berlaku | 12 jam | 12 jam |

### Kolom yang tampil

| Kolom | Arti |
|---|---|
| **Candle 4H** | Candle 4 jam yang mengonfirmasi sinyal |
| **3 Candle Harian** | `GGG` atau `RRR` — tiga hari terakhir searah |
| **TF** | `match_count`: berapa banyak syarat terpenuhi (maks 2 pada mode 1D+4H) |
| **ADX 4H** / **Histogram 4H** | Nilai pada timeframe konfirmasi |
| **ADX 1D** (opsional) | Hanya informasi, **bukan** syarat |

Sinyal yang lebih tua dari 12 jam otomatis dicabut, sehingga daftar tidak pernah
menampilkan peluang basi.

---

## 6. Peringkat Tren 7 Hari

Setiap hari dibuat snapshot:

```
perubahan (%) = (close terakhir / close 7 hari sebelumnya − 1) × 100
```

- 50 koin **naik** teratas dan 50 koin **turun** terbawah.
- Hanya koin dengan turnover 24 jam ≥ `1.000.000` USD (bisa diubah).
- Token saham/ETF (tag `bStocks` Binance) otomatis dibuang — tanpa filter ini daftar
  dipenuhi `NVDAB`, `SOXLB`, `KORUB`.
- Versi grafik dashboard menampilkan **Top 10** agar terbaca; daftar 50 lengkap ada
  di **Analisis ▸ Peringkat Tren 7 Hari**.

---

## 7. Analisis dan daftar lengkap

| Menu | Isi |
|---|---|
| **MACD % Top 5** | Lima koin dengan `MACD %` paling ekstrem pada 1D |
| **Tren 7 Hari — Naik / Turun** | Grafik peringkat 7 hari |
| **Peringkat Tren 7 Hari** | Tabel 50 + 50 dengan filter sisi dan tanggal |
| **Semua Sinyal Kuat** | Seluruh baris snapshot sinyal kuat (bukan hanya 5) |
| **Semua Sinyal 15M** | Seluruh baris snapshot 15M |
| **Nilai MACD % per Simbol** | Pivot nilai indikator per koin |

Gunakan kolom pencarian dan filter **Snapshot Terakhir** untuk menyembunyikan data
historis.

---

## 8. Scan dan Backfill

### Scan otomatis

Cron berjalan sendiri (lihat [bagian 11](#11-jadwal-otomatis)). Tidak ada yang perlu
Anda tekan.

### Scan manual

1. Buka **Binance ▸ Scan**.
2. Pilih baris candle terakhir.
3. Klik **Scan Ulang** — berguna setelah mengubah ambang untuk melihat efeknya segera.

### Backfill (isi data historis)

Data lama tidak otomatis diisi. Lakukan sekali setelah instalasi, atau saat ingin
menambah riwayat grafik:

1. **Konfigurasi ▸ Backfill**.
2. Pilih **Timeframe** — boleh lebih dari satu (6H/1D/1W/1M); bawaannya semua TF aktif.
3. Isi **Jumlah Candle** (bawaan 30) dan **Data sampai tanggal** (bawaan kemarin).
4. Klik **Jalankan**.

Backfill memakai API Binance tanpa API key; 30–120 candle untuk satu timeframe biasanya
selesai dalam hitungan detik sampai satu menit, lebih lama bila semua TF dipilih.

---

## 9. Pengaturan

Satu halaman: **Konfigurasi ▸ Pengaturan Binance**. Tidak ada parameter yang perlu
Anda buat manual — semuanya sudah tersedia dengan nilai bawaan.

### Sinyal Tren Kuat (1D + 4H)

| Field | Bawaan | Keterangan |
|---|---|---|
| Mode Sinyal Kuat | `1D + 4H` | Pilihan lain: `Entry`, `Strict`, `Trend`, `Loose` (aturan lama) |
| Jumlah Koin Dipindai | 200 | Diurut turnover 24 jam |
| Turnover Minimum (USD) | 1.000.000 | Koin di bawah ini tidak dipindai |
| Jumlah per Arah | 5 | Baris yang disimpan per arah |

### Sinyal 15 Menit

| Field | Bawaan | Keterangan |
|---|---|---|
| Jumlah per Arah 15M | 5 | Naikkan bila koin favorit sering berada di peringkat 6+ |
| Jumlah Koin Dipindai 15M | 200 | Diurut turnover 24 jam |
| Turnover Minimum 15M (USD) | 3.000.000 | Ambang masuk universe |
| Umur Sinyal 15M (menit) | 60 | Pengaman bila cron berhenti |
| Maks Koin Diperiksa SAR | 24 | Kandidat per arah yang dicek SAR 5M/1H-nya untuk Sinyal Kuat 15M |

### Peringkat Tren 7 Hari

| Field | Bawaan |
|---|---|
| Jumlah Koin per Sisi | 50 |
| Turnover Minimum (USD) | 1.000.000 |

### Koneksi dan Telegram

| Field | Bawaan |
|---|---|
| Binance Base URL | `https://data-api.binance.vision` |
| Binance Futures URL | `https://fapi.binance.com` |
| Timeout HTTP | 20 detik |
| Kirim Sinyal 15M ke Telegram | mati |
| Bot Token / Chat ID / Telegram API | kosong / kosong / `https://api.telegram.org` |

### Tombol di bagian bawah

| Tombol | Fungsi |
|---|---|
| **Simpan** | Simpan semua nilai. Aman: nilai yang tidak diubah tetap seperti semula |
| **Uji Telegram** | Kirim pesan percobaan ke chat yang diisi |
| **Hitung Ulang Kuat** | Simpan lalu hitung ulang snapshot sinyal kuat sekarang |
| **Hitung Ulang 15M** | Simpan lalu hitung ulang snapshot 15M sekarang (tanpa menunggu candle) |

> **Catatan performa.** Menaikkan *Jumlah Koin Dipindai* membuat pemindaian lebih lama
> (200 koin ≈ 10–20 detik untuk sinyal 15M) dan menambah beban API Binance. Nilai 200
> sudah mencakup sebagian besar koin likuid.

---

## 10. Notifikasi Telegram

1. Buat bot lewat [@BotFather](https://t.me/BotFather), salin **token**.
2. Kirim satu pesan ke bot Anda, lalu buka
   `https://api.telegram.org/bot<TOKEN>/getUpdates` untuk melihat **chat id**.
3. Isi **Bot Token** dan **Chat ID** di Pengaturan, aktifkan
   **Kirim Sinyal 15M ke Telegram**, klik **Simpan**, lalu **Uji Telegram**.
4. Jika pesan uji masuk, notifikasi aktif.

Bentuk pesannya:

```
🟢 BULLISH 15M — 3 sinyal
• NOMUSDT (PERP) · +1.24% · ADX 61.21
• LABUSDT (PERP) · +0.87% · ADX 51.23

🔴 BEARISH 15M — 2 sinyal
• STRKUSDT (PERP) · −2.10% · ADX 46.12

🕑 Candle 10/12 07:45 UTC
```

Hanya **entri baru** yang dikirim. Snapshot pertama setelah aktivasi sengaja tidak
dikirim agar chat tidak dibanjiri.

---

## 11. Jadwal otomatis

| Cron | Interval | Tugas |
|---|---|---|
| `Binance: scan candle yang baru close` | 15 menit | Scan 6H/1D/1W/1M + snapshot sinyal kuat + snapshot tren harian |
| `Binance: sinyal 15M` | 1 menit | Cek candle 15M baru, hitung ulang dashboard 15M |
| `Binance: kedaluwarsakan sinyal kuat` | 30 menit | Cabut sinyal lebih tua dari 12 jam |

Semua bisa dilihat di **Settings ▸ Technical ▸ Scheduled Actions** (butuh akses
developer/administrator). Cron yang dipause berarti dashboard tidak diperbarui.

---

## 12. Istilah dan rumus

| Istilah | Rumus / arti |
|---|---|
| **MACD** | `EMA12 − EMA26` |
| **Signal** | `EMA9` dari MACD |
| **Histogram** | `MACD − Signal`; positif = momentum naik |
| **MACD %** | `100 × MACD / harga` — membuat ambang berlaku lintas koin |
| **+DI / −DI** | Tekanan naik / turun (Wilder, periode 14) |
| **ADX** | Kekuatan tren 0–100 tanpa arah (periode 14); > 20 = tren kuat |
| **Perubahan (%)** | `(close − open) / open × 100` pada candle pemicu |
| **PERP** | Kontrak perpetual Binance (bukan spot) |
| **GGG / RRR** | Tiga candle harian terakhir hijau semua / merah semua |

Angka indikator disimpan 4 desimal dan sudah diverifikasi sama dengan TradingView
(lihat tabel perbandingan di `README.md`).

---

## 13. Mengatasi masalah

| Gejala | Sebab yang paling mungkin | Tindakan |
|---|---|---|
| Dashboard 15M kosong | Tidak ada koin yang lolos 4 syarat pada candle terakhir | Normal. Tunggu candle berikutnya; bukan error |
| Kolom SAR kosong / Sinyal Kuat kosong setelah upgrade | Snapshot lama dihitung sebelum kode SAR aktif | Klik **Hitung Ulang 15M** di Pengaturan, atau tunggu candle 15M berikutnya |
| Koin favorit tidak muncul padahal chart bilang bearish | Candle terakhir hijau, atau ADX di bawah peringkat 5 | Lihat [studi kasus WOO](#studi-kasus-kenapa-woo-tidak-muncul-13-des-2026-0800-wib); naikkan *Jumlah per Arah 15M* |
| Koin muncul sebagai BULL saat chart turun | DI/histogram sudah berbalik lebih dulu; candle pemicu hijau | Tunggu candle merah; sinyal 15M memang cepat berubah |
| Parameter `v_binance.fast_top` tidak ada di System Parameters | Odoo tidak menyimpan parameter yang hanya dibaca | Sejak 18.2.10.5.0 semua parameter dibuat otomatis saat instalasi/upgrade. Cukup upgrade modul |
| Semua dashboard kosong | Cron berhenti atau server tidak bisa menjangkau Binance | Cek **Scan** terakhir; cek koneksi; lihat log Odoo |
| Sinyal kuat hilang setelah beberapa jam | Umur sinyal 12 jam | Normal — sinyal lama dicabut |
| Angka ADX beda tipis dari TradingView | Beda sumber data (spot vs perpetual) dan bar yang dipakai | Selisih wajar; arah dan ambang tetap sama |
| Telegram tidak mengirim | Token/chat id salah, atau belum ada entri baru | Klik **Uji Telegram**; notifikasi hanya untuk entri baru |
| Grafik kosong setelah instalasi | Belum ada backfill | Jalankan **Konfigurasi ▸ Backfill** |

### Melihat log

```bash
sudo journalctl -u odoo18 -n 200 | grep v_binance
sudo tail -200 /var/log/odoo/odoo-server.log | grep v_binance   # bila memakai logfile
```

Baris penting: `v_binance fast <candle>: N simbol, M baris` dan
`v_binance strong (1d4h) <tanggal>: N simbol dipindai`.

---

## 14. Praktik aman

- Aplikasi ini **alat bantu analisis**, bukan sinyal trading atau nasihat investasi.
- ADX/DI menunjukkan **kekuatan dan arah tren**, bukan kepastian harga akan berlanjut.
- Sinyal 15M cepat berubah; selalu periksa candle pemicu dan konteks timeframe besar.
- Jangan mengambil keputusan hanya dari satu dashboard. Gunakan **Dashboard 15M** untuk
  timing dan **Dashboard Sinyal Kuat** untuk arah yang lebih besar.
- Data berasal dari API publik Binance; tidak ada API key, tidak ada order yang dikirim.

---

## 15. Lampiran: parameter

Seluruh parameter disimpan di Odoo dan **dibuat otomatis** oleh modul. Daftar lengkap
beserta nilai bawaan ada di [`README.md` ▸ Konfigurasi](README.md#konfigurasi) dan
[`docs/release-v18.2.10.8.0.md`](docs/release-v18.2.10.8.0.md). Yang tidak tampil di
form Pengaturan (mis. `strong_lookback`, `strong_entry_tf`) tetap tersemai dan bisa
diubah lewat **Settings ▸ Technical ▸ System Parameters** oleh administrator.

---

**Bantuan lebih lanjut:** lihat [`README.md`](README.md) untuk arsitektur dan instalasi,
atau [`docs/`](docs/) untuk catatan rilis tiap versi.
