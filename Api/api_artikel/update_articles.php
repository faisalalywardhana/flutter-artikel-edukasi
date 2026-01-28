<?php
include 'koneksi.php';

$id    = $_POST['id'];
$judul = $_POST['judul'];
$isi   = $_POST['isi'];

$query = mysqli_query($conn,
"UPDATE articles SET judul='$judul', isi='$isi' WHERE id='$id'"
);

echo json_encode([
"status" => $query ? "success" : "error"
]);
