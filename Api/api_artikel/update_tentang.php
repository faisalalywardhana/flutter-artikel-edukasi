<?php
include 'koneksi.php';

$id = $_POST['id'];
$nama = $_POST['nama_aplikasi'];
$deskripsi = $_POST['deskripsi'];
$pembuat = $_POST['pembuat'];
$versi = $_POST['versi'];

$query = mysqli_query($conn, "
UPDATE tentang SET
    nama_aplikasi='$nama',
    deskripsi='$deskripsi',
    pembuat='$pembuat',
    versi='$versi'
WHERE id='$id'
");

if ($query) {
echo json_encode(["status" => "success"]);
} else {
echo json_encode(["status" => "error"]);
}
