<?php
header("Content-Type: application/json");
include 'koneksi.php';

// AMBIL DATA DARI POST
$id       = $_POST['id'] ?? '';
$nama     = $_POST['nama'] ?? '';
$rating   = $_POST['rating'] ?? '';
$komentar = $_POST['komentar'] ?? '';

// VALIDASI
if ($id == '' || $nama == '' || $rating == '' || $komentar == '') {
    echo json_encode([
        "status" => "error",
        "message" => "Data tidak lengkap"
    ]);
    exit;
}

// QUERY UPDATE
$query = mysqli_query(
    $conn,
    "UPDATE ulasan 
    SET nama='$nama', rating='$rating', komentar='$komentar'
    WHERE id='$id'"
);

if ($query) {
    echo json_encode([
        "status" => "success",
        "message" => "Ulasan berhasil diupdate"
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => mysqli_error($conn)
    ]);
}
