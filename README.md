# Tugas P10: Dataset Final Tiket Event Budaya Bali

Ni Putu Widia Novita Kirani · 2501010165 · BIFP-243 Akuisisi dan Manajemen Data, Kelas F, INSTIKI

Dataset berisi 150 transaksi tiket event budaya (19 kolom), periode 2026-03-01 s.d. 2026-08-26.
Datanya adalah data latihan **fiktif** dari dosen pengampu.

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

Hasil verifikasi dokumentasi: 13 dari 13 butir OK.

![Hasil verifikasi](docs/verifikasi.png)

Cara menjalankan: buka notebook di folder `notebooks/`, lalu jalankan semua sel dari atas ke bawah (Python 3 dan pandas).
