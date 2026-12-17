# Proyek Kunjungan Wisata Bali (Pertemuan 8 sampai 10)

- **Nama:** Ni Putu Widia Novita Kirani
- **NIM:** 2501010165
- **Mata kuliah:** Akuisisi dan Manajemen Data (BIFP-243), Kelas F, INSTIKI

## Tentang proyek ini

Saya mengolah data kunjungan wisata Bali dari data mentah sampai menjadi dataset final yang punya dokumentasi. Datanya adalah data contoh fiktif dari dosen. Alur dan kode dasarnya mengikuti notebook praktikum Pertemuan 8, 9, dan 10 dari Dr. I Gede Totok Suryawan, S.Kom., M.T.

## Langkah pengerjaan

| Pertemuan | Yang dikerjakan | Hasil |
|---|---|---|
| 8. Membersihkan data | Menghapus data ganda dan baris uji coba, merapikan nama destinasi, tanggal, angka, dan kategori | 69 baris menjadi 60 baris |
| 9. Transformasi | Menyeragamkan asal pengunjung dan menambah kolom baru | 8 kolom menjadi 26 kolom |
| 10. Dataset final | Membuat data dictionary, metadata, CHANGELOG, verifikasi, dan grafik | Versi 1.0.0 dan 1.0.1 |

Data mentah tidak saya ubah. Buktinya, checksum-nya masih sama dengan yang ada di berkas provenance.

## Dokumentasi Pertemuan 10

1. **Data dictionary:** [docs/data_dictionary.csv](docs/data_dictionary.csv). Semua 26 kolom punya definisi, satuan, dan penanda mentah atau turunan.
2. **Metadata:** [docs/metadata.json](docs/metadata.json). Berisi sumber, periode, jumlah data, lisensi, versi, dan checksum.
3. **CHANGELOG:** [docs/CHANGELOG.md](docs/CHANGELOG.md). Berisi riwayat versi serta contoh kapan versi naik MAJOR, MINOR, dan PATCH.
4. **Verifikasi:** 13 dari 13 butir OK.

![Hasil verifikasi](docs/verifikasi.png)

## Grafik

Grafik dibuat otomatis oleh kode di notebook.

**1. Pengunjung per destinasi.** Pantai Kuta paling banyak, yaitu 4.209 orang. Tanah Lot paling sedikit, 1.746 orang.

![Pengunjung per destinasi](reports/figures/01_pengunjung_per_destinasi.png)

**2. Rata-rata pengunjung per hari.** Paling tinggi hari Selasa (231 orang) dan paling rendah hari Rabu (183 orang).

![Rata-rata pengunjung per hari](reports/figures/02_rata_rata_pengunjung_per_hari.png)

**3. Tren harian.** Garis biru adalah rata-rata 7 hari, supaya naik turunnya lebih mudah dilihat.

![Tren pengunjung](reports/figures/tren_pengunjung_ma7.png)

## Isi folder

| Folder | Isi |
|---|---|
| `data/raw` | data mentah dari dosen |
| `data/interim` | hasil Pertemuan 8 |
| `data/processed` | hasil Pertemuan 9 |
| `data/final` | dataset final Pertemuan 10, pakai versi 1.0.1 |
| `docs` | dokumentasi dan catatan pembersihan |
| `reports/figures` | grafik |
| `notebooks` | kode dari awal sampai akhir beserta hasilnya |

## Cara menjalankan

1. Buka `notebooks/proyek_kunjungan_wisata_p08_p10.ipynb` di Google Colab.
2. Klik **Runtime**, lalu **Run all**. Data mentah diambil otomatis dari repo ini.
