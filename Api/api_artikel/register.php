<?php
include 'koneksi.php';

$username = $_POST['username'];
$password = $_POST['password'];

// Cek username sudah ada atau belum
$cek = mysqli_query($conn,
    "SELECT * FROM users WHERE username='$username'"
);

if (mysqli_num_rows($cek) > 0) {
    echo json_encode([
        'status' => false,
        'message' => 'Username sudah terdaftar'
    ]);
    exit;
}

// Simpan password TANPA hash
$query = mysqli_query($conn,
    "INSERT INTO users (username, password)
    VALUES ('$username', '$password')"
);

if ($query) {
    echo json_encode([
        'status' => true,
        'message' => 'Registrasi berhasil'
    ]);
} else {
    echo json_encode([
        'status' => false,
        'message' => 'Registrasi gagal'
    ]);
}
