# Tugas Pertemuan 10: Dataset Final

- **Nama:** Ni Putu Widia Novita Kirani
- **NIM:** 2501010165
- **Mata kuliah:** Akuisisi dan Manajemen Data (BIFP-243), Kelas F, INSTIKI

Repo ini berisi tiga bagian:

| Bagian | Data | Lokasi |
|---|---|---|
| **1. Proyek kunjungan wisata** (Pertemuan 8 sampai 10) | transaksi wisata, 60 baris | **[buka folder proyek_kunjungan_wisata](proyek_kunjungan_wisata)** |
| **2. Tugas dan latihan Modul 10** | tiket event budaya, 150 baris | dijelaskan di bawah |
| **3. Database SQLite** (Pertemuan 11) | kedua data di atas | **[buka folder pertemuan_11_sqlite](pertemuan_11_sqlite)** |

Kedua data adalah data latihan fiktif dari dosen.

---

# Bagian 2: Dataset Final Tiket Event Budaya Bali

## Masalah pada data awal

Waktu pertama dibuka, datanya belum rapi:

- Format tanggal campur. Ada yang `2026-08-01`, ada juga yang `24/05/2026`.
- Jenis tiket ditulis berbeda-beda. Contohnya `VIP` dan `vip`, atau `Pelajar` dan `Student`.
- Asal pengunjung juga tidak seragam. Contohnya `WNA`, `Turis Asing`, dan `Mancanegara`, padahal maksudnya sama.

## Yang saya lakukan

1. Mengecek data ganda dan data kosong. Hasilnya tidak ada.
2. Menyamakan 49 tanggal ke format tahun-bulan-hari.
3. Merapikan jenis tiket menjadi 3: VIP, Reguler, dan Pelajar.
4. Merapikan asal pengunjung menjadi 2: Domestik dan Mancanegara.
5. Menambahkan kolom baru, misalnya total harga, nama hari, dan penanda akhir pekan.
6. Membuat penjelasan untuk setiap kolom, identitas dataset, dan catatan perubahan.
7. Mengecek ulang semua dokumentasi.
8. Membuat grafik dari dataset final.

Data asli dari dosen tidak saya ubah. Tulisan asli jenis tiket dan asal pengunjung juga masih saya simpan di kolom yang berakhiran `_raw`.

## Jawaban soal

### 1. Data dictionary

Ada di [docs/data_dictionary.csv](docs/data_dictionary.csv). Semua 19 kolom sudah punya definisi, satuan, dan penanda asal kolom: 10 kolom mentah dan 9 kolom turunan. Kolom yang tidak punya satuan saya isi dengan tanda `-`.

### 2. Metadata

Ada di [docs/metadata.json](docs/metadata.json). Isinya sumber data, periode, jumlah baris dan kolom, versi, lisensi, checksum, penanggung jawab, dan cara sitasi. Sumbernya saya tulis apa adanya, yaitu data latihan `event_budaya_latihan.csv` dari dosen.

### 3. CHANGELOG dan versi

Ada di [docs/CHANGELOG.md](docs/CHANGELOG.md). Versi terbaru adalah **1.0.1**. Ini skenario kenaikan versi untuk dataset saya:

| Jenis | Versi | Contoh perubahan |
|---|---|---|
| MAJOR | 1.0.1 menjadi 2.0.0 | Kolom `harga_satuan` diganti nama menjadi `harga_tiket_idr`, sehingga kode lama akan error |
| MINOR | 1.0.1 menjadi 1.1.0 | Data event periode berikutnya ditambahkan, kode lama tetap jalan |
| PATCH | 1.0.0 menjadi 1.0.1 | Nama hari diubah dari bahasa Inggris ke bahasa Indonesia, kolomnya tetap (**sudah dilakukan**) |

Semua nama kolom memakai huruf kecil dan garis bawah (`snake_case`), misalnya `tanggal_event` dan `total_harga`.

### 4. Verifikasi dokumentasi

Hasilnya **13 dari 13 butir OK**. Ini tangkapan layarnya:

![Hasil verifikasi](docs/verifikasi.png)

## Grafik

Grafik ini saya buat dari dataset final versi terbaru (Langkah 8 di notebook).

**1. Jumlah tiket per event.** Festival Layang-Layang paling banyak, yaitu 145 tiket. Paling sedikit Sanur Village Festival, 112 tiket.

![Jumlah tiket per event](reports/figures/01_tiket_per_event.png)

**2. Jumlah tiket per bulan.** Paling banyak untuk event di bulan Mei, yaitu 151 tiket. Data Agustus hanya sampai tanggal 26.

![Jumlah tiket per bulan](reports/figures/02_tiket_per_bulan.png)

**3. Jenis tiket sebelum dan sesudah dirapikan.** Awalnya ada 8 penulisan, sekarang menjadi 3 kategori. Jumlah datanya tetap 150.

![Jenis tiket sebelum dan sesudah](reports/figures/03_jenis_tiket_sebelum_sesudah.png)

## Isi folder

| Berkas | Isi |
|---|---|
| `data/raw/event_budaya_latihan.csv` | data mentah, tidak diubah |
| `data/interim/event_budaya_bersih.csv` | hasil pembersihan |
| `data/final/dataset_tiket_event_budaya_v1.0.0.csv` | dataset final versi pertama |
| `data/final/dataset_tiket_event_budaya_v1.0.1.csv` | **dataset final terbaru** |
| `docs/data_dictionary.csv` | arti, satuan, dan asal setiap kolom |
| `docs/metadata.json` | identitas, sumber, lisensi, dan checksum |
| `docs/CHANGELOG.md` | riwayat dan skenario kenaikan versi |
| `docs/cleaning_log.csv` | catatan setiap langkah pembersihan |
| `docs/mapping_kategori.json` | daftar penyeragaman kategori |
| `docs/peta_nama_kolom.json` | daftar nama kolom lama dan baru |
| `docs/verifikasi.png` | tangkapan layar hasil verifikasi |
| `reports/figures/` | grafik dari dataset final |
| `notebooks/10_dataset_final_event_budaya.ipynb` | proses dari awal sampai akhir |

## Cara menjalankan

1. Buka notebook di Google Colab.
2. Klik **Runtime**, lalu **Run all**.
3. Saat diminta, pilih file `data/raw/event_budaya_latihan.csv`.
