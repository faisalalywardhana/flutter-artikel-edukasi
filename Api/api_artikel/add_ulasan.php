<?php
header("Content-Type: application/json");
include 'koneksi.php';

// VALIDASI DATA
$nama = $_POST['nama'] ?? '';
$rating = $_POST['rating'] ?? '';
$komentar = $_POST['komentar'] ?? '';

if ($nama == '' || $rating == '' || $komentar == '') {
    echo json_encode([
        "status" => "error",
        "message" => "Data tidak lengkap"
    ]);
    exit;
}

// SIMPAN KE DATABASE
$query = mysqli_query(
    $conn,
    "INSERT INTO ulasan (nama, rating, komentar)
    VALUES ('$nama', '$rating', '$komentar')"
);

if ($query) {
    echo json_encode([
        "status" => "success",
        "message" => "Ulasan berhasil disimpan"
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => mysqli_error($conn)
    ]);
}
