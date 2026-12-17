# Tugas Pertemuan 10: dari Data Mentah sampai Dataset Final

| | |
|---|---|
| **Nama** | Ni Putu Widia Novita Kirani |
| **NIM** | 2501010165 |
| **Program studi** | Informatika, INSTIKI (Kelas F) |
| **Mata kuliah** | BIFP-243 Akuisisi dan Manajemen Data |
| **Dosen** | Dr. I Gede Totok Suryawan, S.Kom., M.T. |

Semua data di sini adalah data latihan fiktif dari dosen.

## 1. Tugas ini tentang apa?

Saya mendapat data yang masih berantakan, lalu merapikannya sampai siap dipakai orang lain. Setelah rapi, saya tambahkan penjelasan supaya orang yang membukanya langsung paham isinya.

Ada dua data yang saya olah: **kunjungan wisata** dan **tiket event budaya**. Semua kodenya ada di tiga notebook:

| Notebook | Isinya |
|---|---|
| [08_09_10_kunjungan_wisata](notebooks/08_09_10_kunjungan_wisata.ipynb) | Pertemuan 8 sampai 10 memakai data kunjungan wisata |
| [10_dataset_final_event_budaya](notebooks/10_dataset_final_event_budaya.ipynb) | latihan Modul 10 memakai data tiket event budaya |
| [11_sqlite](notebooks/11_sqlite.ipynb) | Pertemuan 11, memasukkan kedua data ke database |

## 2. Proyek kunjungan wisata

### Masalah di data awal

Data awalnya berisi 69 baris catatan kunjungan ke Pantai Kuta, Sanur, Tanah Lot, dan Ubud Palace. Ini yang membuatnya belum bisa dipakai:

| Masalah | Contohnya |
|---|---|
| Nama tempat ditulis berbeda-beda | `SANUR`, `  sanur `, `Pantai  Kuta ` |
| Tanggal punya tiga format | `2026-02-19`, `12/01/2026`, `2026/01/10` |
| Angka bercampur tulisan | `127 orang`, `Rp 4.854.964` |
| Ada data ganda | 4 baris sama persis, 2 nomor transaksi dicatat dua kali |
| Ada baris yang bukan transaksi | baris percobaan, jumlah pengunjung `-1`, tanggal kosong |

### Yang saya kerjakan

**Pertemuan 8, membersihkan data.** Saya merapikan nama tempat, tanggal, angka, dan kategori. Sebanyak 9 baris dihapus: 4 data ganda, 3 baris yang bukan transaksi, dan 2 nomor yang dicatat dua kali. Sisanya 60 baris.

**Pertemuan 9, menambah informasi.** Dari data yang sudah bersih, saya membuat kolom baru seperti nama hari, akhir pekan, dan tingkat keramaian. Jumlah kolomnya bertambah dari 8 menjadi 26.

**Pertemuan 10, membuat dataset final.** Saya menyimpan hasil akhirnya dan menulis dokumentasinya. Semua pengecekan lolos, 13 dari 13.

### Hasilnya

Pantai Kuta paling banyak dikunjungi, yaitu 4.209 orang. Tanah Lot paling sedikit, 1.746 orang.

![Jumlah pengunjung per destinasi](reports/figures/01_pengunjung_per_destinasi.png)

Grafik lain dan bukti pengecekannya ada di [penjelasan kunjungan wisata](docs/kunjungan_wisata/README.md).

## 3. Latihan Modul 10: tiket event budaya

Data ini berisi 150 pembelian tiket event budaya di Bali. Masalahnya mirip: 49 tanggal formatnya berbeda, dan jenis tiket ditulis dengan 8 cara, misalnya `VIP` dan `vip `.

Setelah dirapikan, jenis tiketnya tinggal tiga: VIP, Reguler, dan Pelajar. Asal pengunjung juga tinggal dua: Domestik dan Mancanegara. Tulisan aslinya tetap saya simpan di kolom yang berakhiran `_raw`.

![Jenis tiket sebelum dan sesudah dirapikan](reports/figures/03_jenis_tiket_sebelum_sesudah.png)

### Jawaban soal

| Yang diminta | Jawaban saya |
|---|---|
| Data dictionary | [data_dictionary.csv](docs/data_dictionary.csv), menjelaskan arti dan satuan 19 kolom |
| Metadata | [metadata.json](docs/metadata.json), berisi sumber, periode, lisensi, dan versi data |
| CHANGELOG | [CHANGELOG.md](docs/CHANGELOG.md), berisi catatan perubahan setiap versi |
| Verifikasi | 13 dari 13 butir OK, buktinya di bawah |

### Kapan nomor versinya naik?

| Versi | Artinya | Contoh |
|---|---|---|
| **1.0.1** (PATCH) | ada isi yang diperbaiki, kolomnya tetap | nama hari diubah ke bahasa Indonesia |
| **1.1.0** (MINOR) | ada data atau kolom yang ditambah | menambah data event bulan berikutnya |
| **2.0.0** (MAJOR) | ada kolom yang dihapus atau diganti nama | `harga_satuan` menjadi `harga_tiket_idr` |

Yang sudah saya lakukan adalah 1.0.1. Dua lainnya hanya contoh.

### Grafik dan bukti pengecekan

Festival Layang-Layang menjual tiket paling banyak, yaitu 145. Event di bulan Mei juga paling ramai, 151 tiket.

![Jumlah tiket per event](reports/figures/01_tiket_per_event.png)

![Jumlah tiket per bulan](reports/figures/02_tiket_per_bulan.png)

![Hasil pengecekan dokumentasi](docs/verifikasi.png)

## 4. Database (Pertemuan 11)

Data yang sudah rapi saya masukkan ke database SQLite. Data event budaya saya pecah menjadi 4 tabel supaya tidak ada informasi yang ditulis berulang.

Saya juga mencoba memasukkan 12 data yang sengaja salah, dan semuanya ditolak. Penjelasan lengkapnya ada di [penjelasan Pertemuan 11](docs/pertemuan_11/README.md).

## 5. Isi setiap folder

| Folder | Isinya |
|---|---|
| `data/raw` | data asli dari dosen, tidak saya ubah |
| `data/interim` | data yang sudah dibersihkan |
| `data/processed` | data wisata yang sudah ditambah kolom baru |
| `data/final` | hasil akhir (pakai yang versi 1.0.1) dan file database |
| `docs` | dokumentasi event budaya, ditambah folder `kunjungan_wisata` dan `pertemuan_11` |
| `notebooks` | kode beserta hasilnya |
| `reports/figures` | grafik |
| `src` | kode SQL Pertemuan 11. Folder `praktikum` berisi SQL dari dosen |

## 6. Cara menjalankan

1. Buka file di folder `notebooks` memakai Google Colab.
2. Klik **Runtime**, lalu **Run all**.
3. Khusus event budaya, pilih file `data/raw/event_budaya_latihan.csv` saat diminta. Dua notebook lainnya mengambil datanya sendiri dari repo ini.

## 7. Yang perlu diketahui

- Karena datanya fiktif, hasilnya tidak menggambarkan keadaan wisata atau event yang sebenarnya.
- Data wisata hanya sampai 1 Maret 2026, jadi angka bulan Maret terlihat kecil karena baru satu hari.
- Di data event, ada tiket VIP yang lebih murah dari Reguler. Itu dari data aslinya, jadi tidak saya ubah.
- Alur proyek wisata mengikuti notebook praktikum dari dosen.
