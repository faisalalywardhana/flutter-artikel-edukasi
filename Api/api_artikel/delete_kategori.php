<?php
header("Content-Type: application/json");
include 'koneksi.php';

$id = $_POST['id'] ?? '';

if ($id == '') {
    echo json_encode([
        "status" => "error",
        "message" => "ID tidak ditemukan"
    ]);
    exit;
}

$query = mysqli_query(
    $conn,
    "DELETE FROM kategori WHERE id='$id'"
);

if ($query) {
    echo json_encode([
        "status" => "success",
        "message" => "Kategori berhasil dihapus"
    ]);
}
