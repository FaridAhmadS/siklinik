# SiKlinik — Sistem Informasi Klinik

SiKlinik merupakan aplikasi berbasis web untuk membantu pengelolaan data pasien, dokter, kunjungan, serta penyajian laporan klinik. Aplikasi ini dibuat untuk memenuhi Mini Project Studi Kasus 4 (SiKlinik) pada mata kuliah **Basis Data Lanjut**.

## Identitas Kelompok

**Kelompok 9 — Kelas 2025B**

| No. | Nama | NIM |
|---|---|---|
| 1 | A’isyah Tri Harfani | 25091397047 |
| 2 | Farid Ahmad Santoso | 25091397050 |
| 3 | Viandra Firzy Darmayu | 25091397073 |

## Teknologi yang Digunakan

- **Backend:** PHP Native 8.x dengan PDO.
- **Database:** MySQL/MariaDB (InnoDB).
- **Frontend:** HTML, CSS, dan JavaScript.
- **Visualisasi:** Chart.js melalui CDN.
- **Web Server:** Apache.
- **Local Development:** XAMPP atau Laragon.

## Fitur Aplikasi

### 1. Dashboard
- Menampilkan ringkasan jumlah pasien, dokter, dan kunjungan.
- Menampilkan total pendapatan kunjungan.
- Menampilkan data kunjungan terbaru.
- Menampilkan informasi kinerja dokter berdasarkan periode.

### 2. Data Pasien
- Menampilkan daftar pasien.
- Menambahkan data pasien.
- Mengubah data pasien.
- Mencari dan memfilter pasien.
- Menghitung usia pasien berdasarkan tanggal lahir.
- Menampilkan detail dan riwayat kunjungan pasien.

### 3. Data Dokter
- Menampilkan daftar dokter.
- Menambahkan dan mengubah data dokter.
- Memfilter dokter berdasarkan spesialisasi.

### 4. Data Kunjungan
- Mendaftarkan kunjungan pasien.
- Memilih pasien dan dokter.
- Mengisi tanggal kunjungan, diagnosis, dan biaya.
- Mencetak bukti kunjungan.
- Melakukan koreksi data kunjungan melalui proses UPDATE.
- Mencatat perubahan data pada tabel `log_koreksi_kunjungan`.

Data kunjungan tidak dapat dihapus agar riwayat pemeriksaan tetap terjaga.

### 5. Laporan dan Penerapan Query SQL

| Kode | Fitur | Konsep SQL |
|---|---|---|
| 4a | Daftar dokter berdasarkan spesialisasi | WHERE |
| 4b | Riwayat kunjungan pasien | JOIN, ORDER BY |
| 4c | Kinerja dokter per bulan | COUNT, SUM |
| 4d | Perhitungan usia dan filter lansia | TIMESTAMPDIFF |
| 4e | Dokter yang menangani lebih dari dua pasien berbeda | COUNT(DISTINCT), HAVING |
| 4f | Komposisi pasien berdasarkan jenis kelamin | GROUP BY |
| 4g | Lima diagnosis terbanyak | ORDER BY, LIMIT |
| 4h | Rata-rata biaya berdasarkan spesialisasi | AVG, ROUND |
| 4i | Dokter yang belum pernah menangani pasien | LEFT JOIN |
| 4j | Pasien dengan lebih dari tiga kunjungan dalam setahun | HAVING |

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
├── README.md
└── ...
```

## Persyaratan Sistem

Sebelum menjalankan aplikasi, pastikan perangkat sudah memiliki:

- PHP versi 8.x.
- Apache Web Server.
- MySQL atau MariaDB.
- Browser seperti Google Chrome atau Microsoft Edge.
- XAMPP atau Laragon sebagai lingkungan server lokal.

## Instalasi dan Konfigurasi

SiKlinik dapat dijalankan menggunakan XAMPP maupun Laragon.

### A. Mengunduh Project

1. Buka repository GitHub SiKlinik.
2. Klik tombol **Code**.
3. Pilih **Download ZIP**.
4. Ekstrak file ZIP.
5. Pastikan folder hasil ekstraksi bernama `siklinik`.

### B. Menempatkan Folder Project

Letakkan folder `siklinik` sesuai dengan web server yang digunakan.

**Jika menggunakan XAMPP:**

```text
C:\xampp\htdocs\siklinik
```

Jika XAMPP terpasang di direktori lain, sesuaikan lokasinya. Contohnya:

```text
D:\xampp2\htdocs\siklinik
```

**Jika menggunakan Laragon:**

```text
D:\laragon\www\siklinik
```

### C. Menjalankan Web Server

**XAMPP:**
1. Buka XAMPP Control Panel.
2. Klik **Start** pada Apache.
3. Klik **Start** pada MySQL.

**Laragon:**
1. Buka Laragon.
2. Klik **Start All**.
3. Pastikan Apache dan MySQL berjalan.

### D. Membuat Database

1. Buka phpMyAdmin melalui browser:

   `http://localhost/phpmyadmin`

2. Buat database baru dengan nama:

   `db_klinik`

3. Pilih database `db_klinik`.
4. Buka tab **Import**.
5. Pilih file `database/schema.sql`.
6. Klik **Import** atau **Go**.

### E. Mengisi Data Contoh

Jika database masih kosong dan membutuhkan data pengujian:

1. Pilih database `db_klinik`.
2. Buka tab **Import**.
3. Pilih file `database/sample_data.sql`.
4. Klik **Import** atau **Go**.

Langkah ini bersifat opsional. Jangan menjalankan ulang file tersebut pada database yang sudah berisi data contoh agar tidak terjadi duplikasi.

### F. Membuat Tabel Log Koreksi

1. Pilih database `db_klinik`.
2. Buka tab **Import**.
3. Pilih file `database/02_tambahan.sql`.
4. Klik **Import** atau **Go**.

File ini digunakan untuk membuat tabel `log_koreksi_kunjungan`. Jalankan sekali setelah struktur database utama tersedia.

### G. Konfigurasi Koneksi Database

Buka file:

```text
config/database.php
```

Sesuaikan konfigurasi koneksi database dengan pengaturan MySQL lokal.

Konfigurasi bawaan:

| Pengaturan | Nilai |
|---|---|
| Host | 127.0.0.1 |
| Database | db_klinik |
| Username | root |
| Password | Kosong |
| Port | 3306 (default MySQL) |

Jika menggunakan password atau port MySQL yang berbeda, sesuaikan konfigurasi tersebut.

### H. Menjalankan Aplikasi

Setelah Apache dan MySQL aktif, buka browser.

**XAMPP maupun Laragon:**

```text
http://localhost/siklinik/
```

Dashboard SiKlinik akan ditampilkan apabila konfigurasi aplikasi dan database sudah sesuai.

## Pengaturan Tanggal Acuan

Aplikasi menggunakan tanggal acuan untuk perhitungan usia pasien dan validasi tanggal kunjungan.

Pengaturan terdapat pada:

```text
config/app.php
```

Konfigurasi demo menggunakan tanggal:

```text
2026-11-13
```

Pengaturan tersebut menggunakan `TANGGAL_ACUAN` dan `MODE_DEMO`.

Untuk menggunakan tanggal server secara aktual, ubah nilai `MODE_DEMO` menjadi `false`, sehingga tanggal acuan mengikuti tanggal server melalui `date('Y-m-d')`.

## Aturan dan Validasi Sistem

- Usia pasien dihitung dari tanggal lahir, bukan disimpan sebagai data tetap.
- Pasien dikategorikan lansia apabila berusia lebih dari 60 tahun.
- Biaya kunjungan harus lebih dari nol.
- Tanggal kunjungan tidak boleh melebihi tanggal acuan.
- Diagnosis wajib diisi.
- Data kunjungan tidak dapat dihapus.
- Koreksi kunjungan dilakukan melalui UPDATE.
- Perubahan data kunjungan dicatat pada tabel log koreksi.
- Laporan kinerja dokter dapat ditampilkan berdasarkan periode bulan dan tahun.

## Skenario Pengujian

1. **Dashboard:** Periksa ringkasan jumlah pasien, dokter, kunjungan, dan pendapatan.
2. **Pasien:** Uji tambah, ubah, pencarian, filter lansia, dan detail pasien.
3. **Pasien:** Uji penghapusan pasien yang masih memiliki kunjungan dan pastikan penghapusan ditolak oleh foreign key.
4. **Dokter:** Uji tambah, ubah, dan filter berdasarkan spesialisasi.
5. **Kunjungan:** Uji pendaftaran kunjungan dengan biaya positif dan tanggal sesuai tanggal acuan.
6. **Kunjungan:** Uji pencetakan bukti kunjungan.
7. **Kunjungan:** Lakukan koreksi data dan periksa perubahan pada tabel `log_koreksi_kunjungan`.
8. **Laporan:** Uji seluruh laporan 4a sampai 4j.
9. **Validasi:** Pastikan tidak tersedia fitur penghapusan kunjungan.

## Catatan Pengujian dan Pengembangan

Aplikasi telah dijalankan menggunakan lingkungan Laragon dan XAMPP dengan database MySQL lokal.

Hasil pengujian dapat dipengaruhi oleh versi PHP, konfigurasi Apache, konfigurasi MySQL/MariaDB, serta pengaturan koneksi database pada masing-masing perangkat.

## Repository

Source code dan pembaruan aplikasi tersedia melalui repository GitHub:

[SiKlinik — GitHub Repository](https://github.com/FaridAhmadS/siklinik)
