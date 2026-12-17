# Tugas P10: Dataset Final Tiket Event Budaya Bali

- **Nama:** Ni Putu Widia Novita Kirani
- **NIM:** 2501010165
- **Mata kuliah:** Akuisisi dan Manajemen Data (BIFP-243), Kelas F, INSTIKI

## Tentang tugas ini

Di tugas ini saya merapikan data penjualan tiket event budaya di Bali, lalu membuat dokumentasinya. Datanya adalah data latihan fiktif dari dosen.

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

Data asli dari dosen tidak saya ubah. Tulisan asli jenis tiket dan asal pengunjung juga masih saya simpan di kolom yang berakhiran `_raw`.

## Isi folder

| Berkas | Isi |
|---|---|
| `data/raw/event_budaya_latihan.csv` | data mentah, tidak diubah |
| `data/interim/event_budaya_bersih.csv` | hasil pembersihan |
| `data/final/dataset_tiket_event_budaya_v1.0.1.csv` | **dataset final terbaru** |
| `docs/data_dictionary.csv` | arti, satuan, dan asal setiap kolom |
| `docs/metadata.json` | identitas, sumber, lisensi, dan checksum |
| `docs/CHANGELOG.md` | riwayat dan skenario kenaikan versi |
| `docs/cleaning_log.csv` | catatan setiap langkah pembersihan |
| `notebooks/10_dataset_final_event_budaya.ipynb` | proses dari awal sampai akhir |

## Hasil pengecekan

Hasil verifikasi dokumentasi: **13 dari 13 butir OK**.

![Hasil verifikasi](docs/verifikasi.png)
