-- query_saya.sql: query analitik tiket event budaya

-- Q1. Event mana yang pendapatannya paling tinggi? (JOIN, GROUP BY, RANK)
SELECT RANK() OVER (ORDER BY SUM(t.jumlah_tiket * t.harga_satuan) DESC) AS peringkat,
       e.nama AS event, e.kabupaten,
       SUM(t.jumlah_tiket) AS tiket,
       SUM(t.jumlah_tiket * t.harga_satuan) AS pendapatan
FROM transaksi_tiket t JOIN event e ON e.id_event = t.id_event
GROUP BY e.id_event
ORDER BY peringkat;

-- Q2. Bagaimana penjualan tiap bulan dibanding bulan sebelumnya? (CTE, LAG)
WITH bulanan AS (
    SELECT strftime('%Y-%m', tanggal_event) AS bulan, SUM(jumlah_tiket) AS tiket
    FROM transaksi_tiket GROUP BY bulan)
SELECT bulan, tiket, tiket - LAG(tiket) OVER (ORDER BY bulan) AS selisih
FROM bulanan ORDER BY bulan;

-- Q3. Berapa persen tiket tiap jenis dibeli pengunjung domestik dan mancanegara? (PARTITION BY)
SELECT j.nama AS jenis, t.asal_pengunjung, SUM(t.jumlah_tiket) AS tiket,
       ROUND(100.0 * SUM(t.jumlah_tiket) / SUM(SUM(t.jumlah_tiket)) OVER (PARTITION BY j.id_jenis), 1) AS persen
FROM transaksi_tiket t JOIN jenis_tiket j ON j.id_jenis = t.id_jenis
GROUP BY j.id_jenis, t.asal_pengunjung
ORDER BY j.nama, t.asal_pengunjung;

-- Q4. Jenis tiket apa yang paling laku di setiap event? (CTE, RANK per event)
WITH urut AS (
    SELECT e.nama AS event, j.nama AS jenis, SUM(t.jumlah_tiket) AS tiket,
           RANK() OVER (PARTITION BY e.id_event ORDER BY SUM(t.jumlah_tiket) DESC) AS rk
    FROM transaksi_tiket t
    JOIN event e ON e.id_event = t.id_event
    JOIN jenis_tiket j ON j.id_jenis = t.id_jenis
    GROUP BY e.id_event, j.id_jenis)
SELECT event, jenis, tiket FROM urut WHERE rk = 1 ORDER BY event;

-- Q5. Berapa tiket terjual secara kumulatif sampai tiap bulan? (running total)
WITH bulanan AS (
    SELECT strftime('%Y-%m', tanggal_event) AS bulan, SUM(jumlah_tiket) AS tiket
    FROM transaksi_tiket GROUP BY bulan)
SELECT bulan, tiket, SUM(tiket) OVER (ORDER BY bulan) AS kumulatif
FROM bulanan ORDER BY bulan;

-- Q6. Komentar apa yang paling sering muncul? (JOIN ke tabel anak)
SELECT k.teks AS komentar, COUNT(*) AS jumlah, COUNT(DISTINCT t.id_event) AS muncul_di_event
FROM komentar k JOIN transaksi_tiket t ON t.id_tiket = k.id_tiket
GROUP BY k.teks ORDER BY jumlah DESC, komentar;
