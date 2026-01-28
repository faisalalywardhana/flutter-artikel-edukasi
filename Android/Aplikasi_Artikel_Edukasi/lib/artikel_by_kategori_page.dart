// Mengubah data JSON dari API menjadi format yang bisa dipakai di Dart
import 'dart:convert';

// Package utama Flutter untuk membangun tampilan UI
import 'package:flutter/material.dart';

// Package HTTP untuk mengambil data dari API (backend)
import 'package:http/http.dart' as http;

// Import halaman detail artikel
import 'artikel_detail_page.dart';

// Halaman Artikel berdasarkan Kategori
// Menggunakan StatefulWidget karena datanya berubah setelah ambil dari API
class ArtikelByKategoriPage extends StatefulWidget {

  // ID kategori untuk request ke API
  final String idKategori;

  // Nama kategori untuk ditampilkan di AppBar dan header
  final String namaKategori;

  // Constructor untuk menerima data dari halaman sebelumnya
  const ArtikelByKategoriPage({
    super.key,
    required this.idKategori,
    required this.namaKategori,
  });

  @override
  State<ArtikelByKategoriPage> createState() =>
      _ArtikelByKategoriPageState();
}

// State dari ArtikelByKategoriPage
class _ArtikelByKategoriPageState
    extends State<ArtikelByKategoriPage> {

  // List untuk menyimpan data artikel dari API
  List artikelList = [];

  // Penanda apakah data masih loading atau sudah selesai
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    // Memanggil fungsi fetchArtikel saat halaman pertama kali dibuka
    fetchArtikel();
  }

  // Fungsi untuk mengambil artikel berdasarkan kategori dari API
  Future<void> fetchArtikel() async {
    final response = await http.get(
      Uri.parse(
        // Mengirim id_kategori ke API menggunakan parameter URL
        'http://10.0.2.2/api_artikel/artikel_by_kategori.php?id_kategori=${widget.idKategori}',
      ),
    );

    // Jika response sukses
    if (response.statusCode == 200) {
      setState(() {
        // Mengubah JSON menjadi List dan menyimpannya ke artikelList
        artikelList = json.decode(response.body);
        isLoading = false;
      });
    } else {
      // Jika gagal, loading dimatikan
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Warna background halaman
      backgroundColor: const Color(0xFFF5F7FA),

      // AppBar menampilkan nama kategori
      appBar: AppBar(
        title: Text(widget.namaKategori),
        centerTitle: true,
      ),

      // Jika masih loading tampilkan loading indicator
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [

          // ================= HEADER KATEGORI =================
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Nama kategori
                Text(
                  widget.namaKategori,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),

                // Deskripsi singkat header
                const Text(
                  'Menampilkan artikel berdasarkan kategori',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          // ================= LIST ARTIKEL =================
          Expanded(
            // Jika artikel kosong
            child: artikelList.isEmpty
                ? const Center(
              child: Text('Artikel belum tersedia'),
            )

            // Jika artikel ada, tampilkan menggunakan ListView
                : ListView.builder(
              padding:
              const EdgeInsets.symmetric(horizontal: 16),
              itemCount: artikelList.length,
              itemBuilder: (context, index) {

                // Menyimpan data artikel per index
                final artikel = artikelList[index];

                return Container(
                  margin:
                  const EdgeInsets.only(bottom: 12),
                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(14),
                    ),
                    child: ListTile(
                      contentPadding:
                      const EdgeInsets.all(16),

                      // Icon artikel di sebelah kiri
                      leading: Container(
                        padding:
                        const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.blue
                              .withOpacity(0.1),
                          borderRadius:
                          BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.article,
                          color: Colors.blue,
                        ),
                      ),

                      // Judul artikel
                      title: Text(
                        artikel['judul'],
                        style: const TextStyle(
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      // Cuplikan isi artikel
                      subtitle: Padding(
                        padding:
                        const EdgeInsets.only(top: 6),
                        child: Text(
                          artikel['isi'],
                          maxLines: 2,
                          overflow:
                          TextOverflow.ellipsis,
                        ),
                      ),

                      // Ketika artikel ditekan
                      onTap: () {
                        // Pindah ke halaman detail artikel
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ArtikelDetailPage(
                                  judul:
                                  artikel['judul'],
                                  isi: artikel['isi'],
                                ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
