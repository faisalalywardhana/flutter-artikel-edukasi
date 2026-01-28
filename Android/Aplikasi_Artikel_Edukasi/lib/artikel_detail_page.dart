// Mengimpor package material Flutter untuk kebutuhan UI
import 'package:flutter/material.dart';

// Halaman Detail Artikel menggunakan StatelessWidget
// Karena datanya hanya ditampilkan dan tidak berubah
class ArtikelDetailPage extends StatelessWidget {

  // Variabel untuk menyimpan judul artikel
  final String judul;

  // Variabel untuk menyimpan isi artikel
  final String isi;

  // Constructor untuk menerima data dari halaman sebelumnya
  const ArtikelDetailPage({
    super.key,
    required this.judul,
    required this.isi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar di bagian atas halaman
      appBar: AppBar(
        title: const Text('Detail Artikel'),
      ),

      // Body halaman dengan padding agar tampilan rapi
      body: Padding(
        padding: const EdgeInsets.all(16),

        // Column digunakan untuk menyusun widget secara vertikal
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Menampilkan judul artikel
            Text(
              judul,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // Garis pembatas antara judul dan isi
            const Divider(),

            const SizedBox(height: 12),

            // Expanded agar isi artikel memenuhi sisa layar
            Expanded(
              // SingleChildScrollView supaya teks bisa discroll jika panjang
              child: SingleChildScrollView(
                child: Text(
                  isi,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5, // Jarak antar baris agar mudah dibaca
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
