-- skema_saya.sql: skema database tiket event budaya (SQLite)
-- Pembuat: Ni Putu Widia Novita Kirani (2501010165)
-- PERINGATAN: baris DROP menghapus tabel lama beserta isinya.
PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS komentar;
DROP TABLE IF EXISTS transaksi_tiket;
DROP TABLE IF EXISTS jenis_tiket;
DROP TABLE IF EXISTS event;

-- EVENT (induk): satu baris per event, supaya kabupaten tidak ditulis berulang
CREATE TABLE event (
    id_event  INTEGER PRIMARY KEY AUTOINCREMENT,
    nama      TEXT NOT NULL,
    kabupaten TEXT NOT NULL,
    CONSTRAINT uq_event_nama UNIQUE (nama),
    CONSTRAINT ck_event_kabupaten CHECK (kabupaten IN
        ('Badung','Bangli','Buleleng','Denpasar','Gianyar','Jembrana','Karangasem','Klungkung','Tabanan'))
);

-- JENIS_TIKET (induk): daftar kelas tiket yang sah
CREATE TABLE jenis_tiket (
    id_jenis INTEGER PRIMARY KEY AUTOINCREMENT,
    nama     TEXT NOT NULL,
    CONSTRAINT uq_jenis_nama UNIQUE (nama),
    CONSTRAINT ck_jenis_nama CHECK (nama IN ('Pelajar','Reguler','VIP'))
);

-- TRANSAKSI_TIKET (anak dari event dan jenis_tiket)
-- total_harga sengaja tidak disimpan karena bisa dihitung: jumlah_tiket * harga_satuan
CREATE TABLE transaksi_tiket (
    id_tiket        TEXT    PRIMARY KEY NOT NULL,
    id_event        INTEGER NOT NULL,
    id_jenis        INTEGER NOT NULL,
    tanggal_event   TEXT    NOT NULL,            -- format 'YYYY-MM-DD'
    asal_pengunjung TEXT    NOT NULL,
    jumlah_tiket    INTEGER NOT NULL,
    harga_satuan    INTEGER NOT NULL,            -- rupiah bulat
    durasi_menit    INTEGER NOT NULL,
    CONSTRAINT fk_transaksi_event FOREIGN KEY (id_event)
        REFERENCES event (id_event) ON DELETE RESTRICT,
    CONSTRAINT fk_transaksi_jenis FOREIGN KEY (id_jenis)
        REFERENCES jenis_tiket (id_jenis) ON DELETE RESTRICT,
    CONSTRAINT ck_transaksi_id CHECK (id_tiket GLOB 'TK[0-9][0-9][0-9][0-9]'),
    CONSTRAINT ck_transaksi_tanggal CHECK (date(tanggal_event) IS NOT NULL AND date(tanggal_event) = tanggal_event),
    CONSTRAINT ck_transaksi_asal CHECK (asal_pengunjung IN ('Domestik','Mancanegara')),
    CONSTRAINT ck_transaksi_jumlah CHECK (typeof(jumlah_tiket) = 'integer' AND jumlah_tiket > 0),
    CONSTRAINT ck_transaksi_harga CHECK (typeof(harga_satuan) = 'integer' AND harga_satuan > 0),
    CONSTRAINT ck_transaksi_durasi CHECK (typeof(durasi_menit) = 'integer' AND durasi_menit > 0)
);

-- KOMENTAR (anak dari transaksi_tiket): paling banyak satu komentar per transaksi
CREATE TABLE komentar (
    id_komentar INTEGER PRIMARY KEY AUTOINCREMENT,
    id_tiket    TEXT NOT NULL,
    teks        TEXT NOT NULL,
    CONSTRAINT uq_komentar_tiket UNIQUE (id_tiket),
    CONSTRAINT fk_komentar_tiket FOREIGN KEY (id_tiket)
        REFERENCES transaksi_tiket (id_tiket) ON DELETE CASCADE,
    CONSTRAINT ck_komentar_teks CHECK (length(trim(teks)) > 0)
);

-- INDEX: PRIMARY KEY dan UNIQUE sudah otomatis punya index, FOREIGN KEY belum
CREATE INDEX idx_transaksi_event   ON transaksi_tiket (id_event);       -- mempercepat JOIN ke event
CREATE INDEX idx_transaksi_jenis   ON transaksi_tiket (id_jenis);       -- mempercepat JOIN ke jenis_tiket
CREATE INDEX idx_transaksi_tanggal ON transaksi_tiket (tanggal_event);  -- mempercepat filter dan urutan per tanggal
