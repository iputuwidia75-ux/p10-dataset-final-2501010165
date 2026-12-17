# CHANGELOG Dataset Tiket Event Budaya

Versi mengikuti Semantic Versioning (MAJOR.MINOR.PATCH).

## [1.0.1] - 2026-12-17
### Diperbaiki
- Nilai kolom `hari` diubah dari bahasa Inggris ke bahasa Indonesia.
- Struktur kolom tidak berubah, sehingga versi naik PATCH.

## [1.0.0] - 2026-12-17
### Ditambahkan
- Rilis awal: 150 baris, 19 kolom (9 turunan), periode 2026-03-01 s.d. 2026-08-26.
- Data dictionary, metadata, cleaning log, dan peta nama kolom.

### Catatan
- `tanggal_event` diseragamkan ke YYYY-MM-DD; tanggal bergaris miring dibaca sebagai hari/bulan/tahun.
- `jenis_tiket` diseragamkan dari 8 ejaan menjadi 3 kategori.
- `asal_pengunjung` diseragamkan dari 6 ejaan menjadi 2 kategori.
- Nilai asli kedua kolom disimpan di kolom berakhiran `_raw`.

## Skenario kenaikan versi
- **MAJOR (2.0.0)**: `harga_satuan` diganti nama menjadi `harga_tiket_idr`. Kode yang memanggil nama lama akan error.
- **MINOR (1.1.0)**: transaksi event periode berikutnya ditambahkan. Kode lama tetap berjalan.
- **PATCH (1.0.2)**: salah ketik pada `nama_event` diperbaiki tanpa mengubah kolom.
