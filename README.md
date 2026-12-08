# SiKlinik — Sistem Informasi Klinik

Aplikasi web PHP Native + MySQL untuk Studi Kasus 4 (SiKlinik), Basis Data Lanjut.

## Teknologi
- PHP Native 8.x dengan PDO
- MySQL/MariaDB (InnoDB)
- HTML, CSS, JavaScript, Chart.js (CDN)

## Fitur dan pemetaan soal
- **4a** — Daftar dokter dengan filter spesialis (`WHERE`).
- **4b** — Detail pasien dan timeline kunjungan menggunakan `JOIN` serta urutan tanggal menurun.
- **4c** — Kinerja dokter bulanan dengan `COUNT` dan `SUM`; periode bulan dapat dipilih.
- **4d** — Perhitungan usia menggunakan `TIMESTAMPDIFF` terhadap tanggal acuan; filter lansia usia >60.
- **4e** — Dokter yang menangani lebih dari dua pasien berbeda menggunakan `COUNT(DISTINCT)` dan `HAVING`.
- **4f** — Komposisi pasien berdasarkan jenis kelamin menggunakan `GROUP BY`.
- **4g** — Lima diagnosa terbanyak menggunakan `ORDER BY` dan `LIMIT`.
- **4h** — Rata-rata biaya per spesialis menggunakan `AVG` dan `ROUND`.
- **4i** — Dokter yang belum pernah menangani pasien menggunakan `LEFT JOIN`.
- **4j** — Pasien rutin dengan lebih dari tiga kunjungan dalam setahun menggunakan `HAVING`.
- CRUD data pasien dan dokter, pencarian, filter, serta pagination.
- Registrasi kunjungan dan bukti kunjungan.
- Koreksi data kunjungan melalui `UPDATE`; perubahan dicatat ke `log_koreksi_kunjungan`.
- Tidak tersedia penghapusan kunjungan, sehingga riwayat kunjungan tetap dipertahankan.

## Instalasi pada Laragon
1. Ekstrak folder `siklinik` ke `D:\laragon\www\`.
2. Jalankan Laragon melalui **Start All**.
3. Buka phpMyAdmin atau HeidiSQL dari Laragon.
4. Jika database belum ada, jalankan `database/schema.sql`.
5. Jika database masih kosong dan membutuhkan data contoh, jalankan `database/sample_data.sql` satu kali. Jangan jalankan ulang pada database yang sudah berisi data.
6. Jalankan `database/02_tambahan.sql` untuk membuat tabel log koreksi. Jalankan sekali; skrip aman dijalankan ulang karena memakai `CREATE TABLE IF NOT EXISTS`.
7. Periksa `config/database.php`. Konfigurasi bawaan: host `127.0.0.1`, database `db_klinik`, user `root`, password kosong.
8. Buka `http://localhost/siklinik/`.

## Tanggal acuan
`config/app.php` menggunakan tanggal demo `2026-11-13` melalui `TANGGAL_ACUAN` dan `MODE_DEMO`. Untuk mode produksi, ubah `MODE_DEMO` menjadi `false`, sehingga tanggal acuan menggunakan tanggal server (`date('Y-m-d')`).

## Skenario uji ringkas
1. Dashboard: ubah periode bulan dan periksa ringkasan serta kinerja dokter.
2. Pasien: tambah, ubah, cari, filter lansia, buka detail, dan coba hapus pasien yang sudah memiliki kunjungan (harus ditolak oleh foreign key).
3. Dokter: tambah, ubah, filter spesialis, dan pilih filter dokter yang menangani >2 pasien berbeda.
4. Kunjungan: registrasikan kunjungan dengan biaya positif dan tanggal tidak melebihi tanggal acuan; cetak bukti.
5. Kunjungan: lakukan koreksi, lalu pastikan tabel `log_koreksi_kunjungan` bertambah satu baris.
6. Laporan: uji pilihan tahun untuk laporan biaya per spesialis dan pasien rutin.
7. Pastikan tidak ada tombol atau endpoint untuk menghapus kunjungan.

## Catatan pengujian
Paket ini telah diperiksa secara struktur dan konsistensi file. Pengujian runtime tetap perlu dilakukan pada instalasi Laragon dan database lokal pengguna karena kredensial, versi MySQL/MariaDB, serta kondisi database dapat berbeda.
