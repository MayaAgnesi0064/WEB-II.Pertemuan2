<?php
$host = "localhost";
$user = "root";
$pass = "";
$db = "dbphp";

$koneksi = mysqli_connect($host, $user, $pass, $db);

if (!$koneksi) {
    die("Koneksi Gagal: " . mysqli_connect_error());
}

// Input data ke database
$sql = "insert into tbphp(nama, pesan) values ('Jeonghan', 'p, inpo pengajian')";
$result = mysqli_query($koneksi, $sql);
if ($result) {
    echo "Data berhasil ditambahkan ke database";
} else {
    echo "Terjadi kesalahan: " . mysqli_error($koneksi);
}
if ($result) {
    echo "Data berhasil ditambahkan ke database";
} else {
    echo "Terjadi kesalahan: " . mysqli_error($koneksi);
}
?>