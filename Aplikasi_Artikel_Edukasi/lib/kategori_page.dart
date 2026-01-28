// Import dart:convert untuk mengolah data JSON dari API
import 'dart:convert';

// Import material flutter untuk kebutuhan tampilan UI
import 'package:flutter/material.dart';

// Import http untuk request ke server (GET & POST)
import 'package:http/http.dart' as http;

// Import halaman form kategori (tambah & edit)
import 'kategori_form_page.dart';

// =======================
// HALAMAN DATA KATEGORI
// Menampilkan list kategori
// Bisa tambah, edit, dan hapus
// =======================
class KategoriPage extends StatefulWidget {
  const KategoriPage({super.key});

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {

  // List untuk menampung data kategori dari database
  List kategoriList = [];

  // Penanda loading saat ambil data dari API
  bool isLoading = false;

  // ================= AMBIL DATA KATEGORI =================
  // Fungsi untuk mengambil data kategori dari server
  Future<void> fetchKategori() async {

    // Aktifkan loading
    setState(() => isLoading = true);

    // Request GET ke API kategori
    final response = await http.get(
      Uri.parse('http://10.0.2.2/api_artikel/get_kategori.php'),
    );

    // Kalau response sukses
    if (response.statusCode == 200) {

      // Decode data JSON
      final data = json.decode(response.body);

      // Simpan data ke list kategori
      setState(() {
        kategoriList = data['data'] ?? data;
      });
    }

    // Matikan loading setelah selesai
    setState(() => isLoading = false);
  }

  // ================= HAPUS KATEGORI =================
  // Fungsi untuk menghapus kategori berdasarkan id
  Future<void> deleteKategori(String id) async {

    // Kirim request POST ke API delete
    final response = await http.post(
      Uri.parse('http://10.0.2.2/api_artikel/delete_kategori.php'),
      body: {'id': id},
    );

    // Decode response dari server
    final data = json.decode(response.body);

    // Jika berhasil dihapus
    if (data['status'] == 'success') {

      // Refresh data kategori
      fetchKategori();

      // Tampilkan notifikasi sukses
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kategori berhasil dihapus')),
      );
    }
  }

  @override
  void initState() {
    super.initState();

    // Saat halaman pertama kali dibuka
    // langsung ambil data kategori
    fetchKategori();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // AppBar bagian atas halaman
      appBar: AppBar(
        title: const Text('Kategori'),
        centerTitle: true,
      ),

      // ================= TOMBOL TAMBAH =================
      // FloatingActionButton untuk menambah kategori
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {

          // Pindah ke halaman form tambah kategori
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const KategoriFormPage(),
            ),
          );

          // Refresh data setelah tambah kategori
          fetchKategori();
        },
      ),

      // ================= ISI HALAMAN =================
      body: isLoading

      // Jika loading tampilkan indikator loading
          ? const Center(child: CircularProgressIndicator())

      // Jika tidak loading tampilkan list kategori
          : ListView.builder(
        itemCount: kategoriList.length,
        itemBuilder: (context, index) {

          // Ambil satu data kategori
          final kategori = kategoriList[index];

          return Card(
            margin: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            child: ListTile(

              // Nama kategori
              title: Text(kategori['nama_kategori']),

              // Menu titik tiga (edit & hapus)
              trailing: PopupMenuButton(

                // Isi menu popup
                itemBuilder: (context) => [

                  // ================= EDIT =================
                  PopupMenuItem(
                    child: const Text('Edit'),
                    onTap: () async {

                      // Pindah ke halaman edit kategori
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => KategoriFormPage(
                            kategori: kategori,
                          ),
                        ),
                      );

                      // Refresh data setelah edit
                      fetchKategori();
                    },
                  ),

                  // ================= HAPUS =================
                  PopupMenuItem(
                    child: const Text('Hapus'),
                    onTap: () {

                      // Delay supaya popup tertutup dulu
                      Future.delayed(
                        Duration.zero,
                            () => deleteKategori(kategori['id']),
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
