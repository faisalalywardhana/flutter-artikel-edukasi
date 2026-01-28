<?php
header("Content-Type: application/json");
include 'koneksi.php';

$nama = $_POST['nama_kategori'] ?? '';

if ($nama == '') {
    echo json_encode([
        "status" => "error",
        "message" => "Nama kategori wajib diisi"
    ]);
    exit;
}

$query = mysqli_query(
    $conn,
    "INSERT INTO kategori (nama_kategori) VALUES ('$nama')"
);

if ($query) {
    echo json_encode([
        "status" => "success",
        "message" => "Kategori berhasil ditambahkan"
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => mysqli_error($conn)
    ]);
}
