// Import material flutter buat komponen UI (Scaffold, AppBar, TextField, dll)
import 'package:flutter/material.dart';

// Import http buat kirim data ke API (POST)
import 'package:http/http.dart' as http;

// =======================
// HALAMAN FORM ARTIKEL
// Bisa dipakai buat:
// - Tambah artikel
// - Edit artikel
// =======================
class ArtikelFormPage extends StatefulWidget {

  // Map artikel dipakai kalau halaman ini dipanggil untuk edit data
  // Kalau null berarti tambah artikel baru
  final Map? artikel;

  // Constructor
  const ArtikelFormPage({super.key, this.artikel});

  @override
  State<ArtikelFormPage> createState() => _ArtikelFormPageState();
}

class _ArtikelFormPageState extends State<ArtikelFormPage> {

  // Controller untuk input judul artikel
  final TextEditingController judulController = TextEditingController();

  // Controller untuk input isi artikel
  final TextEditingController isiController = TextEditingController();

  // Penanda apakah halaman ini mode edit atau tambah
  bool isEdit = false;

  @override
  void initState() {
    super.initState();

    // Kalau data artikel tidak null
    // berarti halaman ini dipakai untuk edit
    if (widget.artikel != null) {
      isEdit = true;

      // Isi TextField dengan data artikel lama
      judulController.text = widget.artikel!['judul'];
      isiController.text = widget.artikel!['isi'];
    }
  }

  // ================= SIMPAN =================
  // Fungsi untuk menyimpan artikel
  // Bisa nambah atau edit tergantung kondisi isEdit
  Future<void> simpanArtikel() async {

    // Tentukan URL API
    // Kalau edit -> update_articles.php
    // Kalau tambah -> add_articles.php
    final url = isEdit
        ? 'http://10.0.2.2/api_artikel/update_articles.php'
        : 'http://10.0.2.2/api_artikel/add_articles.php';

    // Kirim data ke server pakai metode POST
    await http.post(
      Uri.parse(url),
      body: {
        // Kalau edit, kirim juga ID artikelnya
        if (isEdit) 'id': widget.artikel!['id'],

        // Data judul dari input user
        'judul': judulController.text,

        // Data isi artikel dari input user
        'isi': isiController.text,
      },
    );

    // Setelah data berhasil dikirim
    // Kembali ke halaman sebelumnya
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // AppBar di bagian atas
      appBar: AppBar(
        // Judul berubah sesuai mode
        title: Text(isEdit ? 'Edit Artikel' : 'Tambah Artikel'),
      ),

      // Body halaman
      body: Padding(
        // Kasih jarak biar tampilan rapi
        padding: const EdgeInsets.all(16),

        // Column supaya widget disusun ke bawah
        child: Column(
          children: [

            // Input judul artikel
            TextField(
              controller: judulController,
              decoration: const InputDecoration(
                labelText: 'Judul Artikel',
              ),
            ),

            // Jarak antar field
            const SizedBox(height: 12),

            // Input isi artikel
            TextField(
              controller: isiController,

              // Bisa nulis beberapa baris
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Isi Artikel',
              ),
            ),

            // Jarak ke tombol
            const SizedBox(height: 20),

            // Tombol simpan
            ElevatedButton(
              // Ketika diklik, jalankan fungsi simpanArtikel
              onPressed: simpanArtikel,
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }
}
