<?php
header("Content-Type: application/json");
include 'koneksi.php';

// ambil id dari postman
$id = $_POST['id'] ?? '';

if ($id == '') {
    echo json_encode([
        "status" => "error",
        "message" => "ID wajib diisi"
    ]);
    exit;
}

// query delete
$query = mysqli_query(
    $conn,
    "DELETE FROM tentang WHERE id='$id'"
);

if ($query) {
    echo json_encode([
        "status" => "success",
        "message" => "Data tentang berhasil dihapus"
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => mysqli_error($conn)
    ]);
}
