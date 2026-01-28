<?php
header("Content-Type: application/json");
include 'koneksi.php';

$id   = $_POST['id'] ?? '';
$nama = $_POST['nama_kategori'] ?? '';

if ($id == '' || $nama == '') {
    echo json_encode([
        "status" => "error",
        "message" => "Data tidak lengkap"
    ]);
    exit;
}

$query = mysqli_query(
    $conn,
    "UPDATE kategori SET nama_kategori='$nama' WHERE id='$id'"
);

if ($query) {
    echo json_encode([
        "status" => "success",
        "message" => "Kategori berhasil diupdate"
    ]);
}
