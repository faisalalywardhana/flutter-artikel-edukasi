<?php
header("Content-Type: application/json");
include 'koneksi.php';

$nama = $_POST['nama_aplikasi'] ?? '';
$deskripsi = $_POST['deskripsi'] ?? '';
$pembuat = $_POST['pembuat'] ?? '';
$versi = $_POST['versi'] ?? '';

if ($nama == '' || $deskripsi == '' || $pembuat == '' || $versi == '') {
    echo json_encode([
        "status" => "error",
        "message" => "Data tidak lengkap"
    ]);
    exit;
}

$query = mysqli_query($conn, "
    INSERT INTO tentang (nama_aplikasi, deskripsi, pembuat, versi)
    VALUES ('$nama', '$deskripsi', '$pembuat', '$versi')
");

if ($query) {
    echo json_encode(["status" => "success"]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => mysqli_error($conn)
    ]);
}
