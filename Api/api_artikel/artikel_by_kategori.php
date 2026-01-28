<?php
include 'koneksi.php';

$id_kategori = $_GET['id_kategori'];

$query = mysqli_query(
  $conn,
  "SELECT * FROM articles WHERE id_kategori = '$id_kategori'"
);

$result = [];
while ($row = mysqli_fetch_assoc($query)) {
  $result[] = $row;
}

echo json_encode($result);
