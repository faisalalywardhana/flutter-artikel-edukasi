// Mengimpor package material dari Flutter
// Package ini berisi widget-widget dasar untuk membuat tampilan aplikasi
import 'package:flutter/material.dart';

// Mengimpor file login_page.dart
// File ini digunakan sebagai halaman awal (login)
import 'login_page.dart';

// Fungsi utama (entry point) aplikasi Flutter
void main() {
  // Menjalankan aplikasi dengan widget MyApp sebagai root widget
  runApp(const MyApp());
}

// Class MyApp merupakan widget utama aplikasi
// StatelessWidget digunakan karena tampilan tidak berubah secara dinamis
class MyApp extends StatelessWidget {
  // Constructor dengan key (opsional)
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp adalah widget utama untuk aplikasi berbasis Material Design
    return MaterialApp(
      // Menghilangkan banner debug di pojok kanan atas
      debugShowCheckedModeBanner: false,

      // Judul aplikasi (biasanya terlihat di task manager)
      title: 'Aplikasi Artikel Edukasi',

      // Mengatur tema aplikasi
      theme: ThemeData(
        // Warna utama aplikasi menggunakan warna biru
        primarySwatch: Colors.blue,
      ),

      // Menentukan halaman pertama yang dibuka saat aplikasi dijalankan
      // Di sini diarahkan ke halaman LoginPage
      home: const LoginPage(),
    );
  }
}