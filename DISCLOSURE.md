# DISCLOSURE — Penafian dan Pelepasan Tanggung Jawab

**v_binance — Binance Scanner untuk Odoo 18.2**

Versi 1.0 · berlaku 13 Desember 2026 · bagian dari [LICENSE](LICENSE)

---

## Ringkasan

Aplikasi ini adalah **alat bantu edukasi dan analisis teknis**. Aplikasi ini
**bukan ajakan berinvestasi**, bukan rekomendasi, dan bukan nasihat keuangan.

Pembuat aplikasi **tidak bertanggung jawab atas kerugian dalam bentuk apa pun**
yang timbul dari keputusan investasi pengguna, maupun dari keputusan pihak
ketiga yang memakai aplikasi ini. Seluruh keputusan dan seluruh risiko berada
pada yang mengambil keputusan.

Dokumen ini berlaku untuk image Docker, berkas modul, dokumentasi, dashboard,
notifikasi Telegram, dan turunan mana pun dari proyek ini.

---

## 1. Tujuan aplikasi

Aplikasi ini menghitung indikator teknis dari data harga publik Binance —
MACD ternormalisasi, DMI/ADX, dan perubahan harga 7 hari — lalu menyimpannya
di Odoo dan menampilkannya sebagai dashboard.

Tujuannya tiga: mempelajari cara indikator bekerja, membandingkan hasil antar
timeframe, dan menyimpan riwayat sinyal untuk diteliti. Aplikasi tidak
mengeksekusi order, tidak memegang dana, dan tidak mengelola portofolio.

## 2. Bukan ajakan berinvestasi

Tidak ada bagian dari aplikasi ini yang merupakan:

- ajakan membeli, menjual, atau menahan aset kripto tertentu;
- rekomendasi alokasi dana atau ukuran posisi;
- nasihat keuangan, hukum, atau pajak;
- janji imbal hasil, jaminan keuntungan, atau klaim bebas risiko.

Label **BULLISH** atau **BEARISH** pada dashboard adalah keluaran perhitungan
angka, bukan perintah bertransaksi. Angka yang sama dapat dibaca berbeda oleh
dua orang dengan horizon dan toleransi risiko yang berbeda.

## 3. Sinyal bukan ramalan

Sinyal disusun dari harga masa lalu. MACD dan DMI adalah indikator *lagging*:
keduanya baru bergerak setelah harga bergerak. Konsekuensinya:

- sinyal bisa terlambat terhadap pembalikan harga;
- pasar datar menghasilkan banyak sinyal palsu;
- hasil uji mundur (*backtest*) bukan bukti hasil masa depan;
- data yang salah, tertunda, atau tidak lengkap menghasilkan sinyal yang salah.

Tidak ada jaminan bahwa perhitungan bebas dari galat. Perbedaan pembulatan,
zona waktu server, jam Binance, dan kualitas data historis dapat mengubah hasil.

## 4. Risiko yang sepenuhnya milik pengguna

Dengan memakai aplikasi ini, pengguna memahami bahwa aset kripto sangat
berfluktuasi dan bahwa ia dapat kehilangan seluruh dana. Risiko berikut tidak
ditanggung oleh pembuat aplikasi:

- kerugian karena harga bergerak berlawanan dengan posisi;
- likuidasi pada perdagangan berjangka, termasuk karena *leverage*;
- kerugian karena salah memasang order, salah simbol, atau salah ukuran posisi;
- kerugian karena konfigurasi aplikasi yang keliru, termasuk ambang indikator,
  daftar simbol, dan jadwal pemindaian;
- kerugian karena API Binance lambat, membatasi permintaan (*rate limit*),
  berubah, atau berhenti melayani;
- kerugian karena pihak ketiga menyalahgunakan kunci API, akun, atau server;
- kerugian karena gangguan listrik, jaringan, perangkat keras, atau pembaruan
  perangkat lunak;
- kerugian karena perubahan peraturan di yurisdiksi mana pun.

## 5. Pelepasan tanggung jawab terhadap pihak ketiga

Pembuat aplikasi tidak memberikan layanan kepada pihak ketiga dan tidak
memperoleh manfaat dari transaksi pihak ketiga.

Karena itu, pembuat aplikasi **dibebaskan dari segala tuntutan, gugatan, klaim,
dan tanggung jawab** — perdata maupun pidana, termasuk tuntutan ganti rugi dan
biaya hukum — yang diajukan oleh siapa pun sehubungan dengan:

- transaksi yang dibuka, ditutup, atau gagal dilakukan berdasarkan keluaran
  aplikasi ini;
- keputusan pihak ketiga yang memakai aplikasi ini, baik atas izin pengguna
  maupun tanpa izin;
- isi pesan notifikasi Telegram yang diteruskan pengguna kepada pihak ketiga;
- penyajian ulang angka, tangkapan layar, atau sinyal aplikasi ini kepada pihak
  lain, termasuk bila disertai klaim hasil keuntungan;
- penyalahgunaan aplikasi sebagai dasar penawaran jasa pengelolaan dana,
  sinyal berbayar, atau kelas trading.

Pelepasan ini berlaku sejauh diizinkan hukum yang berlaku.

## 6. Ganti rugi

Pengguna setuju untuk membebaskan dan melindungi pembuat aplikasi (*hold
harmless*) dari kerugian, denda, dan biaya hukum yang timbul karena klaim pihak
ketiga, apabila klaim itu berakar pada pemakaian aplikasi oleh pengguna atau
oleh pihak yang memperoleh akses melalui pengguna.

## 7. Tanggung jawab pengguna

Pengguna bertanggung jawab penuh untuk:

- menilai sendiri kelayakan sinyal sebelum bertransaksi;
- membatasi ukuran posisi dan kerugian yang dapat ditanggungnya;
- menjaga kunci API, kata sandi, dan akses server miliknya;
- mematuhi hukum dan peraturan yang berlaku di wilayahnya;
- memastikan pemakaian aplikasi tidak melanggar ketentuan Binance.

Aplikasi ini bukan pengganti nasihat penasihat keuangan berizin. Untuk keputusan
yang menyangkut dana dalam jumlah besar, konsultasikan dengan profesional yang
berwenang.

## 8. Tidak berafiliasi dengan Binance

Proyek ini tidak berafiliasi dengan, tidak disponsori oleh, dan tidak didukung
oleh Binance. Nama Binance dipakai semata untuk menyebut sumber data publik
yang dibaca aplikasi. Seluruh merek dagang milik pemegangnya masing-masing.

## 9. Data dari pihak ketiga

Aplikasi membaca data dari API publik Binance dan menampilkannya sebagaimana
adanya. Pembuat aplikasi tidak mengendalikan, tidak menjamin, dan tidak
bertanggung jawab atas ketersediaan, ketepatan waktu, maupun ketepatan isi data
tersebut.

## 10. Tanpa garansi

Perangkat lunak ini disediakan **"sebagaimana adanya"**, tanpa garansi apa pun,
baik tersurat maupun tersirat, termasuk garansi kelayakan jual dan kesesuaian
untuk tujuan tertentu. Rincian ada di [LICENSE](LICENSE) bagian 6.

Pembuat aplikasi tidak berkewajiban memperbaiki galat, menambah fitur,
memperbarui dokumentasi, atau memberikan dukungan teknis.

## 11. Batas yang tidak dapat dilepaskan

Penafian ini tidak berlaku untuk hal yang menurut hukum tidak dapat dikecualikan
— misalnya kerugian yang timbul dari kesengajaan atau kelalaian berat pembuat
aplikasi. Selebihnya, dokumen ini membatasi tanggung jawab pada risiko usaha
yang dipilih dan dijalankan sendiri oleh pengguna.

Dokumen ini bukan nasihat hukum. Pengguna yang memerlukan kepastian hukum
sebaiknya berkonsultasi dengan penasihat hukum.

## 12. Perubahan dokumen

Penafian ini dapat diperbarui sewaktu-waktu. Versi terbaru selalu berada di
berkas `DISCLOSURE.md` pada repositori ini. Dengan tetap memakai aplikasi
setelah pembaruan, pengguna dianggap menyetujui versi terbaru.

---

## Ringkasan bahasa Inggris

This software is an educational and analytical tool. It is **not** investment
advice, a recommendation, or a solicitation to trade. Signals are computed from
past prices and may be wrong. The author accepts no liability for any loss
incurred by users or by third parties acting on this software's output. Use at
your own risk; the Indonesian text above prevails.

---

Pertanyaan tentang dokumen ini: buka *Issues* di
<https://github.com/prihadi-r/v_binance_v2>.
