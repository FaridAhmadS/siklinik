<?php
session_start();require_once __DIR__.'/../config/database.php';require_once __DIR__.'/../config/app.php';
$id=(int)($_GET['id']??0);
try{$s=$pdo->prepare("DELETE FROM dokter WHERE id_dokter=:id");$s->execute(['id'=>$id]);flash('success','Data dokter berhasil dihapus.');}
catch(PDOException $e){if($e->getCode()==='23000')flash('error','Dokter tidak dapat dihapus karena sudah memiliki riwayat kunjungan.');else flash('error','Data dokter gagal dihapus.');}
redirect('index.php');
