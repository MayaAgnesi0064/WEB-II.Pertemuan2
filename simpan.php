<?php
include 'koneksi.php';

$Nama  = $_POST['nama'];
$Pesan = $_POST['pesan'];

// input data 
$sql = "insert into tbphp(nama, pesan) values ('$Nama', '$Pesan')";
mysqli_query($koneksi, $sql);
?>
Terimakasih <?php echo $nama ?>, pesan yang diinput : <?php echo $pesan ?> <br>
<a href="index.php">kembali ke halaman utama</a>