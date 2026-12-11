# SiKlinik – Sistem Informasi Klinik

SiKlinik merupakan aplikasi berbasis web yang dibuat untuk membantu pengelolaan data pasien, dokter, dan kunjungan klinik. Project ini dibuat untuk memenuhi tugas Mini Project mata kuliah Basis Data Lanjut, Studi Kasus 4.

## Identitas Kelompok

**Kelompok 9 – Kelas 2025B**

| No. | Nama | NIM |
|---|---|---|
| 1 | A’isyah Tri Harfani | 25091397047 |
| 2 | Farid Ahmad Santoso | 25091397050 |
| 3 | Viandra Firzy Darmayu | 25091397073 |

## Teknologi

- PHP Native
- MySQL/MariaDB
- HTML, CSS, JavaScript
- Chart.js

## Fitur Aplikasi

Aplikasi SiKlinik memiliki beberapa fitur utama, yaitu:

- Dashboard untuk melihat ringkasan data klinik.
- Pengelolaan data pasien.
- Pengelolaan data dokter.
- Pendaftaran dan pengelolaan kunjungan pasien.
- Pencetakan bukti kunjungan.
- Koreksi data kunjungan.
- Laporan berdasarkan kebutuhan Studi Kasus 4.

## Penerapan Query SQL

| Kode | Fitur | Query SQL |
|---|---|---|
| 4a | Daftar dokter berdasarkan spesialisasi | WHERE |
| 4b | Riwayat kunjungan pasien | JOIN, ORDER BY |
| 4c | Kinerja dokter per bulan | COUNT, SUM |
| 4d | Perhitungan usia dan filter lansia | TIMESTAMPDIFF |
| 4e | Dokter yang menangani lebih dari dua pasien berbeda | COUNT DISTINCT, HAVING |
| 4f | Komposisi pasien berdasarkan jenis kelamin | GROUP BY |
| 4g | Lima diagnosis terbanyak | ORDER BY, LIMIT |
| 4h | Rata-rata biaya berdasarkan spesialisasi | AVG, ROUND |
| 4i | Dokter yang belum pernah menangani pasien | LEFT JOIN |
| 4j | Pasien dengan lebih dari tiga kunjungan dalam setahun | HAVING |

## Cara Menjalankan Aplikasi

### Persiapan
- PHP 8.x
- Apache
- MySQL/MariaDB
- XAMPP atau Laragon

### Instalasi

1. Download repository ini melalui tombol **Code → Download ZIP**.
2. Ekstrak folder `siklinik`.
3. Letakkan folder aplikasi pada direktori web server:
   - XAMPP: `htdocs/siklinik`
   - Laragon: `www/siklinik`
4. Jalankan Apache dan MySQL.
5. Buka phpMyAdmin melalui `http://localhost/phpmyadmin`.
6. Buat database dengan nama `db_klinik`.
7. Import file SQL dari folder `database` dengan urutan:
   - `schema.sql`
   - `sample_data.sql` (untuk data contoh, jika diperlukan)
   - `02_tambahan.sql`
8. Sesuaikan koneksi database pada file `config/database.php`.
9. Buka aplikasi melalui browser:

   `http://localhost/siklinik/`

**Catatan:** File `sample_data.sql` cukup dijalankan satu kali pada database yang masih kosong.

## Gambaran Umum Sistem

SiKlinik merupakan sistem informasi berbasis web yang dirancang untuk membantu proses administrasi dan pengelolaan data klinik secara terkomputerisasi. Sistem ini mengintegrasikan pengelolaan data pasien, dokter, pendaftaran kunjungan, serta penyajian laporan dalam satu aplikasi.

Dengan adanya sistem ini, proses pencatatan dan pengolahan data klinik menjadi lebih terstruktur sehingga memudahkan petugas dalam memperoleh informasi yang dibutuhkan.

## Alur Kerja Aplikasi

Alur kerja aplikasi SiKlinik terdiri dari beberapa tahapan, yaitu:

1. Dashboard: Menampilkan ringkasan informasi dan data klinik.
2. Data Pasien: Mengelola informasi pasien, mulai dari penambahan hingga perubahan data.
3. Data Dokter: Mengelola informasi dokter dan spesialisasi.
4. Kunjungan: Mencatat pendaftaran serta riwayat kunjungan pasien.
5. Laporan: Menampilkan hasil pengolahan data klinik berdasarkan kebutuhan sistem.

## Struktur Folder dan Fungsinya

| Folder/File | Keterangan |
|---|---|
| `assets/` | Menyimpan file CSS, JavaScript, dan aset tampilan. |
| `config/` | Menyimpan konfigurasi aplikasi dan koneksi database. |
| `database/` | Menyimpan file SQL untuk struktur dan data database. |
| `dokter/` | Mengelola informasi dokter. |
| `includes/` | Menyimpan komponen PHP yang digunakan bersama. |
| `kunjungan/` | Mengelola data kunjungan pasien. |
| `laporan/` | Menampilkan laporan klinik. |
| `pasien/` | Mengelola informasi pasien. |
| `index.php` | Halaman utama aplikasi. |

## Penjelasan Penerapan Query SQL

Dalam aplikasi SiKlinik, SQL digunakan untuk mengolah data agar dapat menghasilkan informasi sesuai kebutuhan klinik.

Beberapa fungsi SQL yang diterapkan antara lain:

- SELECT dan WHERE untuk mengambil data berdasarkan kondisi tertentu.
- JOIN untuk menggabungkan informasi dari beberapa tabel.
- COUNT dan SUM untuk menghitung jumlah data dan total biaya.
- GROUP BY untuk mengelompokkan data berdasarkan kategori.
- HAVING untuk menyaring hasil pengelompokan.
- ORDER BY dan LIMIT untuk mengurutkan serta membatasi hasil data.
- AVG dan ROUND untuk menghitung dan membulatkan nilai rata-rata.
- LEFT JOIN untuk menampilkan data yang belum memiliki hubungan dengan tabel lain.
- TIMESTAMPDIFF untuk menghitung selisih waktu, termasuk usia pasien.

Penerapan query tersebut membantu proses pengolahan data dan penyajian laporan menjadi lebih efektif.

## Tujuan dan Manfaat Aplikasi

Pembuatan aplikasi SiKlinik bertujuan untuk menerapkan konsep basis data lanjut dalam sebuah sistem informasi klinik.

Manfaat aplikasi ini meliputi:

1. Mempermudah pengelolaan data pasien dan dokter.
2. Membantu pencatatan kunjungan pasien.
3. Mempermudah pencarian informasi dan riwayat kunjungan.
4. Membantu penyajian laporan berdasarkan data klinik.
5. Menerapkan penggunaan relasi tabel dan query SQL dalam pengembangan aplikasi.

## Pengembangan Sistem

Untuk meningkatkan kualitas aplikasi, SiKlinik masih dapat dikembangkan melalui beberapa penambahan, seperti peningkatan keamanan data, pengelolaan hak akses pengguna, pengembangan tampilan laporan, serta penyempurnaan fitur pencarian dan penyaringan data.

## Konfigurasi Database

Pengaturan koneksi database bawaan:

- Host: `127.0.0.1`
- Database: `db_klinik`
- Username: `root`
- Password: kosong

Sesuaikan pengaturan apabila konfigurasi MySQL pada perangkat berbeda.

## Tanggal Acuan

Tanggal acuan untuk kebutuhan demonstrasi menggunakan `2026-11-13`. Pengaturan terdapat pada `config/app.php`.

Untuk menggunakan tanggal aktual dari server, ubah nilai `MODE_DEMO` menjadi `false`.


