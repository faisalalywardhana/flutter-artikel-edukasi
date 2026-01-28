<?php
include 'koneksi.php';

$query = mysqli_query($conn, "SELECT * FROM tentang LIMIT 1");
$data = mysqli_fetch_assoc($query);

echo json_encode([
"status" => "success",
"data" => $data
]);
