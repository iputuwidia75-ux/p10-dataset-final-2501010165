# Pertemuan 11: Menyimpan Dataset ke Database SQLite

- **Nama:** Ni Putu Widia Novita Kirani
- **NIM:** 2501010165
- **Mata kuliah:** Akuisisi dan Manajemen Data (BIFP-243), Kelas F, INSTIKI

## Tentang bagian ini

Di sini saya memindahkan dataset dari CSV ke database, supaya datanya tidak berulang dan data yang salah otomatis ditolak.

| Bagian | Data | Keterangan |
|---|---|---|
| A. Praktikum | kunjungan wisata | memakai berkas SQL dari dosen |
| B. Tugas | tiket event budaya | skema, uji, dan query dibuat untuk dataset final saya |

Kedua data adalah data latihan fiktif dari dosen.

## Jawaban soal

| Nomor | Yang diminta | Jawaban saya |
|---|---|---|
| 1 | ERD minimal 3 entitas, dibuat di Draw.io | 4 entitas |
| 2 | PK dan FK, minimal 5 CHECK, minimal 3 index | 4 PK, 3 FK, 9 CHECK, dan 3 index |
| 3 | Minimal 5 data salah ditolak | 12 data ditolak |
| 4 | Minimal 5 query (JOIN, GROUP BY, window function) | 6 query |
| 5 | Penjelasan 1NF, 2NF, dan 3NF | ada di bawah, buktinya di notebook bagian B2 |

Dataset yang dipakai adalah hasil Pertemuan 10, yaitu tiket event budaya versi 1.0.1.

## ERD

![ERD](../erd.png)

ERD ini dibuat dalam format Draw.io. File aslinya [erd.drawio](../erd.drawio), bisa dibuka lagi di [app.diagrams.net](https://app.diagrams.net).

Cara membaca tandanya: **PK** adalah kunci utama, **FK** menghubungkan ke tabel lain, dan **UQ** berarti isinya tidak boleh kembar.

- Satu **event** bisa punya banyak transaksi.
- Satu **jenis tiket** dipakai di banyak transaksi.
- Satu **transaksi** paling banyak punya satu komentar.

## Kenapa dipecah jadi 4 tabel?

- **1NF:** setiap sel berisi satu nilai dan `id_tiket` tidak ada yang kembar.
- **2NF:** kunci utamanya hanya satu kolom.
- **3NF:** kabupaten ditentukan oleh event, jadi dipindah ke tabel `event`. Kabupaten cukup ditulis 5 kali, bukan 150 kali. Total harga tidak disimpan karena bisa dihitung.

Buktinya ada di notebook bagian B2.

## Uji data salah

Saya mencoba 12 perintah yang sengaja salah, misalnya jumlah tiket nol, tanggal dengan format salah, dan kabupaten di luar Bali. Hasilnya **12 dari 12 ditolak**. Sebaliknya, satu data yang benar saya coba juga dan diterima. Daftarnya ada di [hasil_uji_constraint.csv](hasil_uji_constraint.csv).

## Hasil query

- Pendapatan tertinggi: **Festival Layang-Layang**, Rp21.975.000.
- Tiket paling banyak terjual untuk event bulan **Mei 2026**, yaitu 151 tiket.
- Komentar paling sering: tempat duduk penuh dan panas, muncul 35 kali.

![Pendapatan per event](grafik_pendapatan_event.png)

## Isi folder

| Berkas | Isi |
|---|---|
| `notebooks/11_sqlite.ipynb` | kode dan hasilnya |
| `src/skema_saya.sql` | pembuatan tabel, aturan, dan index |
| `src/uji_constraint_saya.sql` | 12 data yang sengaja salah |
| `src/query_saya.sql` | 6 query analitik |
| `src/praktikum/` | berkas SQL dari dosen |
| `data/final/event_budaya.db` | database tugas |
| `data/final/kunjungan_wisata.db` | database praktikum |
| `docs/erd.png` dan `docs/erd.drawio` | gambar ERD dan file Draw.io-nya |
| `docs/pertemuan_11/` | hasil uji dan grafik |

## Cara menjalankan

Buka notebook di Google Colab, lalu klik **Runtime** dan **Run all**. Berkas yang dibutuhkan diambil otomatis dari repo ini.
