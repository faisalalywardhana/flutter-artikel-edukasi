// Import dart:convert untuk mengolah data JSON dari API
import 'dart:convert';

// Import material flutter untuk UI
import 'package:flutter/material.dart';

// Import http untuk request ke server (GET & POST)
import 'package:http/http.dart' as http;

// Import halaman form artikel (buat tambah & edit)
import 'artikel_form_page.dart';

// =======================
// HALAMAN DATA ARTIKEL
// Menampilkan list artikel
// Bisa tambah, edit, dan hapus
// =======================
class ArtikelPage extends StatefulWidget {
  const ArtikelPage({super.key});

  @override
  State<ArtikelPage> createState() => _ArtikelPageState();
}

class _ArtikelPageState extends State<ArtikelPage> {

  // List untuk menampung data artikel dari database
  List artikelList = [];

  @override
  void initState() {
    super.initState();

    // Saat halaman pertama kali dibuka
    // langsung ambil data artikel dari API
    fetchArtikel();
  }

  // ================= READ =================
  // Fungsi untuk mengambil data artikel dari database
  Future<void> fetchArtikel() async {

    // Request GET ke API
    final response = await http.get(
      Uri.parse('http://10.0.2.2/api_artikel/get_articles.php'),
    );

    // Decode data JSON dari response
    final jsonData = json.decode(response.body);

    // Simpan data ke list artikelList
    setState(() {
      artikelList = jsonData['data'];
    });
  }

  // ================= DELETE =================
  // Fungsi untuk menghapus artikel berdasarkan id
  Future<void> deleteArtikel(String id) async {

    // Kirim request POST ke API delete
    await http.post(
      Uri.parse('http://10.0.2.2/api_artikel/delete_articles.php'),
      body: {'id': id},
    );

    // Refresh data setelah artikel dihapus
    fetchArtikel();

    // Tampilkan notifikasi berhasil hapus
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Artikel berhasil dihapus')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // AppBar di bagian atas
      appBar: AppBar(
        title: const Text('Data Artikel'),
        centerTitle: true,
      ),

      // ================= BUTTON TAMBAH =================
      // Tombol + untuk menambah artikel
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {

          // Pindah ke halaman form artikel
          // await supaya nunggu halaman form ditutup
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ArtikelFormPage(),
            ),
          );

          // Setelah balik dari form
          // data artikel di-refresh lagi
          fetchArtikel();
        },
      ),

      // List artikel ditampilkan menggunakan ListView
      body: ListView.builder(
        padding: const EdgeInsets.all(12),

        // Jumlah item sesuai data dari database
        itemCount: artikelList.length,

        itemBuilder: (context, index) {

          // Ambil satu data artikel
          final a = artikelList[index];

          return Card(
            child: ListTile(

              // Judul artikel
              title: Text(a['judul']),

              // Isi artikel
              subtitle: Text(a['isi']),

              // Menu titik tiga (edit & hapus)
              trailing: PopupMenuButton(

                // Isi menu popup
                itemBuilder: (_) => [

                  // ================= EDIT =================
                  PopupMenuItem(
                    child: const Text('Edit'),
                    onTap: () async {

                      // Pindah ke halaman form edit
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ArtikelFormPage(
                            artikel: a, // kirim data artikel
                          ),
                        ),
                      );

                      // Refresh data setelah edit
                      fetchArtikel();
                    },
                  ),

                  // ================= HAPUS =================
                  PopupMenuItem(
                    child: const Text('Hapus'),
                    onTap: () {

                      // Delay supaya popup tertutup dulu
                      Future.delayed(
                        Duration.zero,
                            () => deleteArtikel(a['id']),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
