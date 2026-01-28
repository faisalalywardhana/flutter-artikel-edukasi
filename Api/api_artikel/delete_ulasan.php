<?php
header("Content-Type: application/json");
include 'koneksi.php';

// Ambil ID dari POST
$id = $_POST['id'] ?? '';

if ($id == '') {
    echo json_encode([
        "status" => "error",
        "message" => "ID tidak boleh kosong"
    ]);
    exit;
}

// Query delete
$query = mysqli_query(
    $conn,
    "DELETE FROM ulasan WHERE id = '$id'"
);

if ($query) {
    echo json_encode([
        "status" => "success",
        "message" => "Ulasan berhasil dihapus"
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => mysqli_error($conn)
    ]);
}
