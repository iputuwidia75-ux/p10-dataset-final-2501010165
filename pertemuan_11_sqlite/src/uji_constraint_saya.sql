-- uji_constraint_saya.sql: setiap perintah SENGAJA salah dan harus DITOLAK
-- Baris komentar tepat di atas perintah menjadi nama uji.

-- 1. Nama event kembar
INSERT INTO event (nama, kabupaten) VALUES ('Pesta Kesenian Bali', 'Denpasar');

-- 2. Kabupaten di luar Bali
INSERT INTO event (nama, kabupaten) VALUES ('Festival Uji', 'Surabaya');

-- 3. Jenis tiket tidak dikenal
INSERT INTO jenis_tiket (nama) VALUES ('Gratis');

-- 4. id_tiket kembar
INSERT INTO transaksi_tiket VALUES ('TK1000', 1, 1, '2026-05-01', 'Domestik', 2, 50000, 90);

-- 5. Event tidak ada di tabel induk
INSERT INTO transaksi_tiket VALUES ('TK9001', 999, 1, '2026-05-01', 'Domestik', 2, 50000, 90);

-- 6. Format tanggal salah
INSERT INTO transaksi_tiket VALUES ('TK9002', 1, 1, '01/05/2026', 'Domestik', 2, 50000, 90);

-- 7. Asal pengunjung belum diseragamkan
INSERT INTO transaksi_tiket VALUES ('TK9003', 1, 1, '2026-05-01', 'WNA', 2, 50000, 90);

-- 8. Jumlah tiket nol
INSERT INTO transaksi_tiket VALUES ('TK9004', 1, 1, '2026-05-01', 'Domestik', 0, 50000, 90);

-- 9. Harga berupa teks
INSERT INTO transaksi_tiket VALUES ('TK9005', 1, 1, '2026-05-01', 'Domestik', 2, 'mahal', 90);

-- 10. Tanggal kosong
INSERT INTO transaksi_tiket VALUES ('TK9006', 1, 1, NULL, 'Domestik', 2, 50000, 90);

-- 11. Komentar hanya berisi spasi
INSERT INTO komentar (id_tiket, teks) VALUES ('TK1000', '   ');

-- 12. Menghapus event yang masih punya transaksi
DELETE FROM event WHERE nama = 'Pesta Kesenian Bali';
