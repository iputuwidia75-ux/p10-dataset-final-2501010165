# Tugas Pertemuan 10: dari Data Mentah sampai Dataset Final

| | |
|---|---|
| **Nama** | Ni Putu Widia Novita Kirani |
| **NIM** | 2501010165 |
| **Program studi** | Informatika, INSTIKI (Kelas F) |
| **Mata kuliah** | BIFP-243 Akuisisi dan Manajemen Data |
| **Dosen** | Dr. I Gede Totok Suryawan, S.Kom., M.T. |

Semua data di sini adalah data latihan fiktif dari dosen, jadi tidak ada data pribadi siapa pun.

**Daftar isi**

1. [Tugas ini tentang apa?](#1-tugas-ini-tentang-apa)
2. [Masalah di data awal](#2-masalah-di-data-awal)
3. [Isi setiap folder](#3-isi-setiap-folder)
4. [Urutan pengerjaan](#4-urutan-pengerjaan)
5. [Penjelasan tiap pertemuan](#5-penjelasan-tiap-pertemuan)
6. [Jawaban soal](#6-jawaban-soal)
7. [Hasil dan grafik](#7-hasil-dan-grafik)
8. [Aturan yang saya ikuti](#8-aturan-yang-saya-ikuti)
9. [Cara menjalankan](#9-cara-menjalankan)
10. [Daftar periksa](#10-daftar-periksa)
11. [Yang perlu diketahui](#11-yang-perlu-diketahui)

## 1. Tugas ini tentang apa?

Saya mendapat data yang masih berantakan, lalu merapikannya sampai siap dipakai orang lain. Setelah rapi, saya tambahkan penjelasan supaya orang yang membukanya langsung paham isinya tanpa harus bertanya ke saya.

Ada dua data yang saya olah:

| Data | Isinya | Awalnya | Hasil akhirnya |
|---|---|---|---|
| **Kunjungan wisata** | catatan kunjungan ke 4 tempat wisata di Bali, 1 Januari sampai 1 Maret 2026 | 69 baris, 9 kolom | 60 baris, 26 kolom |
| **Tiket event budaya** | pembelian tiket 5 event budaya, 1 Maret sampai 26 Agustus 2026 | 150 baris, 10 kolom | 150 baris, 19 kolom |

Data kunjungan wisata adalah proyek praktikum dari Pertemuan 8 sampai 10. Data tiket event budaya saya pakai untuk menjawab soal di akhir Modul 9, 10, dan 11.

## 2. Masalah di data awal

### Kunjungan wisata

| Masalah | Contohnya di data |
|---|---|
| Nama tempat ditulis berbeda-beda | `SANUR`, `  sanur `, `Pantai  Kuta ` |
| Asal pengunjung punya banyak ejaan | `domestik` dan `DOMESTIK`, `Mancanegara` dan `Asing` |
| Tanggal punya tiga format | `2026-02-19`, `12/01/2026`, `2026/01/10` |
| Angka bercampur tulisan | `127 orang`, `Rp 4.854.964` |
| Ada baris yang sama persis | nomor 22, 49, 50, dan 53 tercatat dua kali |
| Nomor sama, tetapi isinya beda | nomor 1 (319 dan 344 orang), nomor 27 (260 dan 285 orang) |
| Ada baris yang bukan transaksi | nomor 9001 (percobaan), 61 (jumlah `-1`), dan 62 (tanggal kosong) |
| Ada kolom yang tidak terisi | kolom `Keterangan` kosong semua |

### Tiket event budaya

| Masalah | Contohnya di data |
|---|---|
| Tanggal punya dua format | 49 tanggal ditulis seperti `24/05/2026` |
| Jenis tiket ditulis dengan 8 cara | `VIP`, `vip `, `REGULER`, `Student`, `pelajar` |
| Asal pengunjung ditulis dengan 6 cara | `lokal`, `domestik `, `WNA`, `Turis Asing` |
| Komentar punya spasi berlebih | 26 komentar |

## 3. Isi setiap folder

```
p10-dataset-final-2501010165/
├── README.md
├── data/
│   ├── raw/          data asli dari dosen
│   ├── interim/      data yang sudah dibersihkan
│   ├── processed/    data yang sudah ditambah kolom baru
│   └── final/        hasil akhir dan database
├── docs/             dokumentasi event budaya dan ERD
│   ├── kunjungan_wisata/
│   ├── pertemuan_09/
│   └── pertemuan_11/
├── notebooks/        kode beserta hasilnya
├── reports/figures/  grafik
└── src/              kode SQL
    └── praktikum/
```

| Folder | Gunanya | Isinya |
|---|---|---|
| `data/raw` | Menyimpan data asli. Tidak pernah saya ubah, supaya selalu bisa dicek ulang. | `transaksi_wisata_raw_2026-12-11.csv` dan berkas asal-usulnya, `event_budaya_latihan.csv` |
| `data/interim` | Menyimpan data setelah dibersihkan. | `transaksi_bersih.csv` (60 baris, 8 kolom), `event_budaya_bersih.csv` (150 baris, 12 kolom) |
| `data/processed` | Menyimpan data setelah ditambah kolom baru. | `transaksi_transformed.csv` (26 kolom), `event_budaya_transformed.csv` (24 kolom), dan rekap bentuk wide dan long |
| `data/final` | Hasil akhir yang siap dipakai. Pakai yang versi 1.0.1. | dataset wisata dan event budaya versi 1.0.0 dan 1.0.1, ditambah dua database |
| `docs` | Menjelaskan arti data dan apa saja yang sudah saya ubah. | data dictionary, metadata, CHANGELOG, catatan pembersihan, ERD, dan bukti verifikasi |
| `notebooks` | Kode dari awal sampai akhir, lengkap dengan hasilnya. | 4 notebook |
| `reports/figures` | Menyimpan grafik. | 3 grafik wisata dan 3 grafik event budaya |
| `src` | Menyimpan kode SQL Pertemuan 11. | 3 berkas SQL buatan saya, dan folder `praktikum` yang berisi SQL dari dosen |

Setiap folder utama juga punya README singkat yang menjelaskan isi berkasnya.

## 4. Urutan pengerjaan

| Urutan | Notebook | Data yang dipakai | Hasilnya |
|---|---|---|---|
| 1 | [08_09_10_kunjungan_wisata](notebooks/08_09_10_kunjungan_wisata.ipynb) | data mentah wisata | dataset final wisata, dokumentasi, dan grafik |
| 2 | [09_transformasi_event_budaya](notebooks/09_transformasi_event_budaya.ipynb) | data mentah event budaya | 8 fitur baru, bentuk wide dan long, dan perbandingan skala |
| 3 | [10_dataset_final_event_budaya](notebooks/10_dataset_final_event_budaya.ipynb) | data mentah event budaya | dataset final event budaya, dokumentasi, dan grafik |
| 4 | [11_sqlite](notebooks/11_sqlite.ipynb) | kedua dataset final | dua database dan hasil ujinya |

**Kenapa data wisata berkurang dari 69 menjadi 60 baris?**

| Langkah | Dihapus | Sisa |
|---|---|---|
| Data awal | | 69 |
| Baris yang sama persis (nomor 22, 49, 50, 53) | 4 | 65 |
| Baris yang bukan transaksi (nomor 61, 62, 9001) | 3 | 62 |
| Nomor yang dicatat dua kali dengan isi berbeda (nomor 1, 27) | 2 | **60** |

Untuk nomor 1 dan 27, saya memakai catatan yang muncul pertama. Data event budaya tidak berkurang karena tidak ada baris yang ganda.

## 5. Penjelasan tiap pertemuan

### Pertemuan 8: membersihkan data

Di tahap ini saya memperbaiki yang salah. Nama tempat, tanggal, dan angka saya samakan bentuknya, lalu baris yang ganda atau bukan transaksi saya hapus. Kategori yang kosong saya isi dari nama tempatnya, misalnya Sanur pasti Pantai.

Setiap langkah dicatat di [cleaning_log.csv](docs/kunjungan_wisata/cleaning_log.csv): apa yang diubah, berapa baris, dan alasannya.

### Pertemuan 9: menambah informasi

Datanya sudah benar, jadi sekarang saya menambah kolom yang membantu saat dianalisis. Dari 8 kolom menjadi 26. Beberapa contohnya:

| Kolom baru | Artinya |
|---|---|
| `hari`, `akhir_pekan` | nama hari, dan apakah hari itu Sabtu atau Minggu |
| `segmen_kunjungan` | tingkat keramaian: Sepi, Sedang, Ramai, atau Sangat Ramai |
| `pendapatan_per_pengunjung` | pendapatan dibagi jumlah pengunjung |
| `pengunjung_ma7` | rata-rata 7 hari terakhir, supaya naik turunnya mudah dilihat |

Asal pengunjung juga saya samakan menjadi dua: Domestik dan Mancanegara. Tulisan aslinya tetap ada di kolom `asal_pengunjung_raw`.

Langkah yang sama saya terapkan ke data event budaya untuk menjawab soal Modul 9.

### Pertemuan 10: membuat dataset final

Di tahap ini data diberi nomor versi dan penjelasan. Versi 1.0.0 adalah rilis pertama. Setelah itu nama hari saya ubah dari bahasa Inggris ke bahasa Indonesia, sehingga menjadi versi 1.0.1.

Terakhir, notebook memeriksa 13 hal, misalnya apakah semua kolom sudah punya penjelasan dan apakah jumlah barisnya cocok. Hasilnya 13 dari 13 OK, baik untuk data wisata maupun event budaya.

### Pertemuan 11: memasukkan data ke database

Kedua data saya masukkan ke database SQLite. Data event budaya saya pecah menjadi 4 tabel supaya tidak ada informasi yang ditulis berulang:

| Tabel | Jumlah baris |
|---|---|
| `event` | 5 |
| `jenis_tiket` | 3 |
| `transaksi_tiket` | 150 |
| `komentar` | 150 |

Saya juga mencoba memasukkan 12 data yang sengaja salah, misalnya jumlah tiket nol. Semuanya ditolak oleh database, sedangkan data yang benar diterima. Hasil uji dan hasil query ada di [penjelasan Pertemuan 11](docs/pertemuan_11/README.md).

Hubungan antartabelnya bisa dilihat di ERD berikut (file Draw.io: [erd.drawio](docs/erd.drawio)):

![ERD tiket event budaya](docs/erd.png)

## 6. Jawaban soal

Semua soal di bagian ini saya kerjakan dengan data tiket event budaya.

### Soal Modul 9

Jawabannya ada di [09_transformasi_event_budaya](notebooks/09_transformasi_event_budaya.ipynb).

| Nomor | Yang diminta | Jawaban saya |
|---|---|---|
| 1 | Minimal 6 fitur turunan dan alasannya | 8 fitur, misalnya `total_bayar`, `akhir_pekan`, dan `segmen_pembelian` |
| 2 | Mapping minimal 2 kolom | `jenis_tiket` dan `asal_pengunjung`, di [mapping_kategori.json](docs/pertemuan_09/mapping_kategori.json) |
| 3 | Bentuk wide dan long | [wide](data/processed/event_tiket_wide.csv) enak dibaca di laporan, [long](data/processed/event_tiket_long.csv) enak dipakai untuk grafik |
| 4 | Min-max dan z-score | dibandingkan di kolom `total_bayar`, saya memilih z-score karena ada transaksi yang jauh lebih besar |

### Soal Modul 10

| Yang diminta | Jawaban saya |
|---|---|
| Data dictionary | [data_dictionary.csv](docs/data_dictionary.csv), menjelaskan arti dan satuan 19 kolom |
| Metadata | [metadata.json](docs/metadata.json), berisi sumber, periode, lisensi, dan versi data |
| CHANGELOG | [CHANGELOG.md](docs/CHANGELOG.md), berisi catatan perubahan setiap versi |
| Verifikasi | 13 dari 13 butir OK, buktinya ada di gambar di bawah |

**Kapan nomor versinya naik?**

| Versi | Artinya | Contoh |
|---|---|---|
| **1.0.1** (PATCH) | ada isi yang diperbaiki, kolomnya tetap | nama hari diubah ke bahasa Indonesia |
| **1.1.0** (MINOR) | ada data atau kolom yang ditambah | menambah data event bulan berikutnya |
| **2.0.0** (MAJOR) | ada kolom yang dihapus atau diganti nama | `harga_satuan` menjadi `harga_tiket_idr` |

Yang sudah saya lakukan adalah 1.0.1. Dua lainnya hanya contoh.

**Bukti verifikasi:**

![Hasil verifikasi dokumentasi event budaya](docs/verifikasi.png)

Dokumentasi yang sama untuk data wisata ada di [penjelasan kunjungan wisata](docs/kunjungan_wisata/README.md).

### Soal Pertemuan 11

Datanya adalah dataset final hasil Pertemuan 10. Jawabannya ada di [11_sqlite](notebooks/11_sqlite.ipynb), bagian B.

| Nomor | Yang diminta | Jawaban saya |
|---|---|---|
| 1 | ERD minimal 3 entitas, dibuat di Draw.io | 4 entitas: [erd.png](docs/erd.png) dan [erd.drawio](docs/erd.drawio) |
| 2 | PK dan FK, minimal 5 CHECK, minimal 3 index | 4 PK, 3 FK, 9 CHECK, dan 3 index di [skema_saya.sql](src/skema_saya.sql) |
| 3 | Minimal 5 data salah ditolak | 12 data ditolak: [hasil_uji_constraint.csv](docs/pertemuan_11/hasil_uji_constraint.csv) |
| 4 | Minimal 5 query | 6 query di [query_saya.sql](src/query_saya.sql) |
| 5 | Penjelasan 1NF, 2NF, dan 3NF | dijelaskan beserta buktinya di notebook bagian B2 |

## 7. Hasil dan grafik

Semua grafik dibuat oleh kode di notebook dari dataset final.

### Kunjungan wisata

| Tempat | Pengunjung | Pendapatan |
|---|---|---|
| Pantai Kuta | 4.209 orang | Rp58.835.910 |
| Sanur | 3.872 orang | Rp48.821.162 |
| Ubud Palace | 2.791 orang | Rp40.104.059 |
| Tanah Lot | 1.746 orang | Rp19.501.400 |
| **Total** | **12.618 orang** | **Rp167.262.531** |

Pantai Kuta paling ramai. Tetapi jumlah catatannya juga paling banyak, yaitu 20, sedangkan Tanah Lot hanya 9.

![Jumlah pengunjung per tempat wisata](reports/figures/01_pengunjung_per_destinasi.png)

Kalau dilihat per hari, rata-rata paling tinggi ada di hari Selasa (231 orang) dan paling rendah di hari Rabu (183 orang).

![Rata-rata pengunjung per hari](reports/figures/02_rata_rata_pengunjung_per_hari.png)

### Tiket event budaya

| Event | Tiket terjual | Pendapatan |
|---|---|---|
| Festival Layang-Layang | 145 | Rp21.975.000 |
| Pesta Kesenian Bali | 134 | Rp19.575.000 |
| Ubud Writers Festival | 128 | Rp14.450.000 |
| Sanur Village Festival | 112 | Rp13.675.000 |
| Festival Seni Badung | 124 | Rp12.100.000 |
| **Total** | **643** | **Rp81.775.000** |

![Jumlah tiket per event](reports/figures/01_tiket_per_event.png)

Tiket paling banyak terjual untuk event di bulan Mei, yaitu 151 tiket.

![Jumlah tiket per bulan](reports/figures/02_tiket_per_bulan.png)

Grafik berikut menunjukkan jenis tiket sebelum dan sesudah dirapikan. Dari 8 cara penulisan, sekarang tinggal tiga: VIP, Reguler, dan Pelajar.

![Jenis tiket sebelum dan sesudah dirapikan](reports/figures/03_jenis_tiket_sebelum_sesudah.png)

## 8. Aturan yang saya ikuti

- Data di `data/raw` tidak boleh diubah. Notebook memeriksanya lagi di akhir, dan hasilnya masih sama dengan data awal.
- Semua perbaikan dilakukan lewat kode, bukan diedit langsung di file.
- Setiap perubahan harus punya alasan dan dicatat.
- Nama kolom memakai huruf kecil dan garis bawah, misalnya `jumlah_tiket`.
- Nama file dataset final selalu memakai nomor versi, misalnya `v1.0.1`.

## 9. Cara menjalankan

1. Buka salah satu file di folder `notebooks` memakai Google Colab.
2. Klik **Runtime**, lalu **Run all**.
3. Khusus notebook event budaya, pilih file `data/raw/event_budaya_latihan.csv` saat diminta.

Tiga notebook lainnya mengambil datanya sendiri dari repo ini, jadi tidak perlu mengunggah apa pun.

## 10. Daftar periksa

- [x] Data mentah tidak berubah
- [x] Data wisata 60 baris dan 26 kolom
- [x] Data event budaya 150 baris dan 19 kolom
- [x] Data dictionary, metadata, dan CHANGELOG sudah ada untuk kedua data
- [x] Verifikasi 13 dari 13 untuk kedua data
- [x] Grafik dibuat dari dataset final
- [x] Soal Modul 9, 10, dan 11 sudah dijawab semua
- [x] Database menolak semua data yang sengaja salah

## 11. Yang perlu diketahui

- Karena datanya fiktif, hasilnya tidak menggambarkan keadaan wisata atau event yang sebenarnya.
- Data wisata hanya sampai 1 Maret 2026, jadi angka bulan Maret terlihat kecil karena baru satu hari.
- Di data event, ada tiket VIP yang lebih murah dari Reguler. Itu dari data aslinya, jadi tidak saya ubah.
- Alur proyek wisata dan sebagian SQL mengikuti notebook praktikum dari dosen.
