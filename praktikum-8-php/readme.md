# Praktikum 8: CRUD Buku (PHP & MySQL)

Aplikasi web CRUD (Create, Read, Update, Delete) data buku menggunakan PHP (PDO) dan database MySQL, disusun langkah demi langkah sesuai modul **Praktikum 8: CRUD Buku dari Nol**.

## Struktur File yang Dibuat

Di dalam arsip proyek tersedia dua versi folder:
- `crud-buku/` — Implementasi lengkap sesuai modul utama (Langkah 1–8) hingga Lanjutan A, B, dan C.
- `crud-buku-tugas-mandiri/` — Versi lanjutan untuk **Tugas Mandiri** dengan tambahan kolom `penerbit`.

Setiap folder berisi file berikut:

| File | Tugas | Keterangan |
| :--- | :--- | :--- |
| `koneksi.php` | Koneksi database | Menghubungkan PHP ke MySQL (`crud_buku`) menggunakan PDO dan menyediakan fungsi `e()` untuk keamanan output HTML. |
| `style.css` | Tampilan | Mengatur gaya halaman, tabel, form input, tombol, kotak pencarian, serta pesan sukses dan error. |
| `index.php` | Menampilkan data (**Read**) | Menampilkan daftar buku, notifikasi aksi, pencarian, pagination (5 data per halaman), dan nama kategori via `LEFT JOIN`. |
| `tambah.php` | Menambah data (**Create**) | Form tambah buku dengan validasi input, pilihan kategori, dan *prepared statement* `INSERT`. |
| `edit.php` | Mengubah data (**Update**) | Form edit buku yang memuat data lama, validasi input, pilihan kategori terpilih, dan *prepared statement* `UPDATE`. |
| `hapus.php` | Menghapus data (**Delete**) | Menghapus data buku berdasarkan `id` khusus melalui request `POST` agar aman dari akses URL langsung. |
| `crud_buku.sql` | Perintah database | Script SQL untuk membuat database `crud_buku`, tabel `buku`, tabel `kategori`, relasi *foreign key*, dan data awal. |

## Fitur yang Sudah Diimplementasikan

1. **CRUD Dasar (Langkah 2–8)**
   - Menampilkan daftar buku dari database, menambah buku baru, mengubah data buku, dan menghapus data dengan konfirmasi JavaScript.
   - Menggunakan *prepared statement* PDO untuk mencegah SQL Injection dan `htmlspecialchars` (`e()`) untuk mencegah XSS.
   - Pola *redirect* (`header("Location: ...")` + `exit`) setelah `POST` agar *refresh* browser tidak mengirim ulang data.

2. **Pencarian (Lanjutan A)**
   - Pencarian buku berdasarkan `judul` atau `penulis` menggunakan query `LIKE`.

3. **Pagination (Lanjutan B)**
   - Membatasi tampilan maksimal **5 buku per halaman** menggunakan `LIMIT` dan `OFFSET`, dengan tautan navigasi halaman yang tetap mempertahankan kata kunci pencarian.

4. **Kategori dengan Foreign Key & JOIN (Lanjutan C)**
   - Tabel `kategori` terhubung ke `buku.kategori_id` dengan `ON DELETE SET NULL`.
   - `index.php` menggunakan `LEFT JOIN` agar buku yang belum memiliki kategori tetap tampil sebagai `-`.
   - `tambah.php` dan `edit.php` dilengkapi dropdown `<select>` kategori dari database.

5. **Tugas Mandiri (`crud-buku-tugas-mandiri`)**
   - Menambahkan kolom `penerbit` pada tabel `buku` dan mengintegrasikannya pada halaman daftar (`index.php`), form tambah (`tambah.php`), dan form edit (`edit.php`).

## Cara Menjalankan di Komputer Lokal (XAMPP)

1. Buka **XAMPP Control Panel**, lalu klik **Start** pada **Apache** dan **MySQL**.
2. Salin seluruh isi folder `crud-buku` (atau `crud-buku-tugas-mandiri`) ke dalam `C:\xampp\htdocs\crud-buku` (tanpa subfolder tambahan di dalamnya).
3. Buka `http://localhost/phpmyadmin`, pilih tab **SQL**, lalu salin dan jalankan seluruh isi file `crud_buku.sql`.
4. Buka browser dan akses `http://localhost/crud-buku/`.

## Catatan Pengumpulan

- Upload seluruh folder `crud-buku` beserta file `.sql` ke repositori GitHub `praktikum-8-php`.
- Siapkan tangkapan layar (*screenshot*) untuk: daftar buku, form tambah, form edit yang terisi, dan dialog konfirmasi hapus.
- Sertakan proposal *final project* kelompok (2–3 orang, maksimal 1 halaman) berisi tema, tabel yang direncanakan, dan fitur.
