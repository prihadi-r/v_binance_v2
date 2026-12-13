# Catatan teknis: image terkompilasi

Rilis ini dikirim sebagai image Docker yang di dalamnya modul `v_binance` sudah
berbentuk ekstensi native. Dokumen ini menjelaskan isi image dan batasannya.

## Isi modul di dalam image

```
/mnt/extra-addons/v_binance/
├── __manifest__.py                       metadata (satu-satunya .py)
├── __init__.cpython-312-x86_64-linux-gnu.so
├── hooks.cpython-312-x86_64-linux-gnu.so
├── models/  (16 × .so + __init__.cpython-312-…so)
├── views/  data/  security/  wizard/  static/
```

- **19 ekstensi native**, **0 berkas `.py` modul**, **0 `.pyc`**
  (`PYTHONDONTWRITEBYTECODE=1`).
- `__manifest__.py` tetap ada karena Odoo membacanya sebagai data, bukan kode.
- `tests/` dan `migrations/` tidak disertakan.

## Versi manifest

Image dasar `odoo:18.0` hanya menerima manifest dengan serie `18.0.*`; manifest
`18.2.*` ditolak dengan `ValueError: invalid manifest`. Karena itu manifest di
dalam image ditulis **`18.0.10.8.0`**, sedangkan nomor rilis aplikasi tetap
**`18.2.10.8.0`** pada label `V_BINANCE_VERSION`, tag, dan nama aset. Isi modul
sama; yang berbeda hanya prefix serie pada manifest.

## Mengapa `.so` tidak bisa dipindah sembarangan

Ekstensi terikat pada:

- versi CPython (`cpython-312`),
- arsitektur (`x86_64-linux-gnu`),
- glibc minimum (dibangun di Ubuntu 24.04, glibc 2.39).

Image ini dibangun di atas `odoo:18.0` resmi sehingga cocok untuk image
tersebut. Menjalankannya di Python 3.11/3.13 atau Alpine/musl akan gagal saat
impor. Gunakan image yang disediakan, atau minta build untuk platform lain.

## Mengapa nama ekstensinya `odoo.addons.*`

Cython menanamkan nama modul ke dalam `.so`. Odoo menolak kelas model yang
`__module__`-nya tidak diawali `odoo.addons.`:

```python
assert module.startswith('odoo.addons.'), \
    "Invalid import of %s.%s, it should start with 'odoo.addons'."
```

Karena itu ekstensi dibangun sebagai `odoo.addons.v_binance.models.<modul>`.
Konsekuensinya: `.so` hanya bisa dimuat lewat jalur impor Odoo, bukan
`import v_binance` biasa.

## Paket dengan `__init__` terkompilasi

Python 3 menerima paket yang `__init__`-nya berupa ekstensi
(`__init__.cpython-312-…so`). Karena itu paket akar dan `models/` memakai
`__init__.so`, dan tidak ada `.py` yang tersisa selain manifest.

## Verifikasi

```bash
make verify
```

Skrip memeriksa isi image: hanya `__manifest__.py` yang berbentuk `.py`, tidak
ada `.pyc`, dan minimal 19 ekstensi `.so`.

## Batasan

Kompilasi bukan enkripsi: string dan struktur masih bisa diperiksa dari biner.
Kode sumber tidak disertakan; pemakaian komersial atau modifikasi
memerlukan izin pemilik (lihat LICENSE).
