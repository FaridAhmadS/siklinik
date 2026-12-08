-- OPSIONAL: jalankan hanya pada database kosong.
-- Jangan jalankan ulang jika data contoh sudah pernah dimasukkan.
USE db_klinik;

INSERT INTO dokter (nama_dokter, spesialis) VALUES
('dr. Andi Pratama','Umum'),
('dr. Siti Rahma','Anak'),
('dr. Budi Santoso','Penyakit Dalam'),
('dr. Rina Amelia','Kandungan'),
('dr. Dimas Putra','Kulit dan Kelamin'),
('dr. Maya Lestari','Umum'),
('dr. Rizky Firmansyah','Gigi');

INSERT INTO pasien (nama,tgl_lahir,jenis_kelamin,alamat) VALUES
('Ahmad Fauzi','1990-05-12','L','Surabaya'),
('Siti Aminah','1985-08-21','P','Sidoarjo'),
('Budi Hartono','1955-03-10','L','Surabaya'),
('Dewi Anggraini','2000-11-15','P','Gresik'),
('Rudi Setiawan','1960-07-25','L','Mojokerto'),
('Nina Permata','1995-02-18','P','Surabaya'),
('Agus Salim','1948-09-05','L','Lamongan'),
('Putri Maharani','2010-06-30','P','Sidoarjo'),
('Fajar Nugroho','1975-12-01','L','Surabaya'),
('Lina Marlina','1988-04-17','P','Gresik');

INSERT INTO kunjungan (id_pasien,id_dokter,tgl_kunjungan,diagnosa,biaya) VALUES
(1,1,'2026-11-01','Demam dan flu',150000),
(2,2,'2026-11-02','Infeksi saluran pernapasan',200000),
(3,3,'2026-11-03','Hipertensi',250000),
(4,1,'2026-11-04','Demam',150000),
(5,3,'2026-11-05','Diabetes',300000),
(1,1,'2026-11-06','Batuk dan pilek',150000),
(6,4,'2026-11-07','Pemeriksaan rutin',250000),
(7,3,'2026-11-08','Nyeri sendi',300000),
(8,2,'2026-11-09','Demam ringan',200000),
(9,5,'2026-11-10','Alergi kulit',175000),
(10,1,'2026-11-11','Sakit kepala',150000),
(1,1,'2026-11-12','Pemeriksaan lanjutan',150000),
(2,2,'2026-11-13','Kontrol kesehatan',200000),
(3,3,'2026-11-13','Kontrol hipertensi',250000),
(5,3,'2026-11-13','Kontrol diabetes',300000);
