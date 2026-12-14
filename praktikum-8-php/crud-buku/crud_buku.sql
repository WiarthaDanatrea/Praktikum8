-- Langkah 2: Buat Database dan Tabel Buku
CREATE DATABASE crud_buku;
USE crud_buku;

CREATE TABLE buku (
    id      INT UNSIGNED NOT NULL AUTO_INCREMENT,
    judul   VARCHAR(150) NOT NULL,
    penulis VARCHAR(100) NOT NULL,
    tahun   INT NOT NULL,
    stok    INT NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO buku (judul, penulis, tahun, stok) VALUES
('Laskar Pelangi', 'Andrea Hirata', 2005, 5),
('Bumi Manusia', 'Pramoedya A. Toer', 1980, 3),
('Filosofi Teras', 'Henry Manampiring', 2018, 4);

-- Lanjutan C.1: Tambah Tabel Kategori (Foreign Key)
CREATE TABLE kategori (
    id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nama VARCHAR(50) NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO kategori (nama) VALUES ('Novel'), ('Pengembangan Diri'), ('Teknologi');

ALTER TABLE buku
    ADD COLUMN kategori_id INT UNSIGNED NULL,
    ADD FOREIGN KEY (kategori_id) REFERENCES kategori (id) ON DELETE SET NULL;

UPDATE buku SET kategori_id = 1 WHERE judul IN ('Laskar Pelangi', 'Bumi Manusia');
UPDATE buku SET kategori_id = 2 WHERE judul = 'Filosofi Teras';
UPDATE buku SET kategori_id = 3 WHERE judul = 'Clean Code';
