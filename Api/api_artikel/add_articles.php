<?php
include 'koneksi.php';

$judul = $_POST['judul'];
$isi = $_POST['isi'];

$query = mysqli_query($conn,
"INSERT INTO articles (judul, isi) VALUES ('$judul','$isi')"
);

echo json_encode([
"status" => $query ? "success" : "error"
]);
