# SiKlinik — Sistem Informasi Klinik

Aplikasi web berbasis PHP Native dan MySQL untuk Studi Kasus 4 (SiKlinik) pada mata kuliah Basis Data Lanjut.

## Identitas Kelompok

**Kelompok 9 — Kelas 2025B**

| No. | Nama | NIM |
|---|---|---|
| 1 | A’isyah Tri Harfani | 25091397047 |
| 2 | Farid Ahmad Santoso | 25091397050 |
| 3 | Viandra Firzy Darmayu | 25091397073 |

## Teknologi

- PHP Native 8.x dengan PDO
- MySQL/MariaDB (InnoDB)
- HTML, CSS, dan JavaScript
- Chart.js (CDN)

## Fitur Aplikasi

- **4a** — Daftar dokter berdasarkan spesialisasi menggunakan `WHERE`.
- **4b** — Detail pasien dan riwayat kunjungan menggunakan `JOIN` dan `ORDER BY`.
- **4c** — Kinerja dokter per bulan menggunakan `COUNT` dan `SUM`.
- **4d** — Perhitungan usia menggunakan `TIMESTAMPDIFF` dan filter lansia usia lebih dari 60 tahun.
- **4e** — Dokter yang menangani lebih dari dua pasien berbeda menggunakan `COUNT(DISTINCT)` dan `HAVING`.
- **4f** — Komposisi pasien berdasarkan jenis kelamin menggunakan `GROUP BY`.
- **4g** — Lima diagnosis terbanyak menggunakan `ORDER BY` dan `LIMIT`.
- **4h** — Rata-rata biaya per spesialis menggunakan `AVG` dan `ROUND`.
- **4i** — Dokter yang belum pernah menangani pasien menggunakan `LEFT JOIN`.
- **4j** — Pasien rutin dengan lebih dari tiga kunjungan dalam setahun menggunakan `HAVING`.

Fitur pendukung:
- CRUD data pasien dan dokter.
- Pencarian, filter, dan pagination.
- Registrasi kunjungan dan pencetakan bukti kunjungan.
- Koreksi data kunjungan melalui `UPDATE`.
- Pencatatan perubahan pada tabel `log_koreksi_kunjungan`.
- Tidak menyediakan penghapusan data kunjungan agar riwayat tetap terjaga.

## Struktur Folder

```text
siklinik/
├── assets/
│   ├── css/
│   └── js/
├── config/
├── database/
│   ├── schema.sql
│   ├── sample_data.sql
│   └── 02_tambahan.sql
├── dokter/
├── includes/
├── kunjungan/
├── laporan/
├── pasien/
├── index.php
└── README.md
```

## Instalasi pada Laragon

1. Ekstrak folder `siklinik` ke direktori `D:\laragon\www\`.
2. Jalankan Laragon dengan memilih **Start All**.
3. Buka phpMyAdmin atau HeidiSQL.
4. Jika database belum tersedia, jalankan `database/schema.sql`.
5. Jika database masih kosong dan membutuhkan data contoh, jalankan `database/sample_data.sql` satu kali.
6. Jalankan `database/02_tambahan.sql` untuk membuat tabel log koreksi.
7. Periksa konfigurasi koneksi pada `config/database.php`.
8. Buka aplikasi melalui alamat berikut:

   `http://localhost/siklinik/`

**Catatan:** Jangan menjalankan ulang `sample_data.sql` pada database yang sudah berisi data karena dapat menambahkan data contoh kembali.

Konfigurasi bawaan menggunakan:
- Host: `127.0.0.1`
- Database: `db_klinik`
- Username: `root`
- Password: kosong

Sesuaikan konfigurasi jika pengaturan database lokal berbeda.

## Tanggal Acuan

File `config/app.php` menggunakan tanggal demo `2026-11-13` melalui `TANGGAL_ACUAN` dan `MODE_DEMO`.

Untuk mode produksi, ubah `MODE_DEMO` menjadi `false` agar tanggal acuan menggunakan tanggal server (`date('Y-m-d')`).

## Skenario Pengujian

1. Dashboard: periksa ringkasan dan kinerja dokter berdasarkan periode bulan.
2. Pasien: uji tambah, ubah, pencarian, filter lansia, detail pasien, dan penghapusan pasien yang masih memiliki kunjungan.
3. Dokter: uji tambah, ubah, filter spesialis, dan dokter yang menangani lebih dari dua pasien berbeda.
4. Kunjungan: uji registrasi dengan biaya positif dan tanggal sesuai tanggal acuan.
5. Kunjungan: cetak bukti kunjungan dan lakukan koreksi data.
6. Pastikan perubahan tercatat pada tabel `log_koreksi_kunjungan`.
7. Laporan: uji pilihan tahun dan laporan yang tersedia.
8. Pastikan tidak tersedia fitur penghapusan kunjungan.

## Catatan Pengujian

Paket proyek telah diperiksa dari sisi struktur dan konsistensi file. Pengujian runtime tetap perlu dilakukan pada instalasi Laragon dan database lokal karena konfigurasi serta versi MySQL/MariaDB dapat berbeda.
