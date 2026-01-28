// ================= IMPORT =================

// Digunakan untuk mengubah data JSON dari API menjadi format Dart
// dan sebaliknya (encode & decode)
import 'dart:convert';

// Package utama Flutter untuk membuat tampilan UI (widget, scaffold, dll)
import 'package:flutter/material.dart';

// Package http untuk melakukan request ke API
// Digunakan untuk GET (ambil data) dan POST (kirim data)
import 'package:http/http.dart' as http;

// ================= STATEFUL WIDGET =================
// Menggunakan StatefulWidget karena:
// - Data ulasan bisa berubah
// - Bisa tambah, edit, dan hapus (CRUD)
// - UI perlu di-refresh ketika data berubah
class UlasanPage extends StatefulWidget {
  const UlasanPage({super.key});

  @override
  State<UlasanPage> createState() => _UlasanPageState();
}

class _UlasanPageState extends State<UlasanPage> {
  // ================= CONTROLLER INPUT =================

  // Controller untuk mengambil input nama dari TextField
  final TextEditingController namaController = TextEditingController();

  // Controller untuk mengambil input komentar dari TextField
  final TextEditingController komentarController = TextEditingController();

  // ================= VARIABEL =================

  // Variabel rating, default nilai awalnya 5 bintang
  int rating = 5;

  // Digunakan untuk menandai proses loading
  // Supaya tombol tidak ditekan berkali-kali
  bool isLoading = false;

  // List untuk menyimpan data ulasan dari database (via API)
  List ulasanList = [];

  // ================= INIT =================
  @override
  void initState() {
    super.initState();
    // Saat halaman pertama kali dibuka
    // otomatis langsung mengambil data ulasan dari API
    fetchUlasan();
  }

  // ================= READ (GET DATA) =================
  // Fungsi READ dalam CRUD
  // Digunakan untuk mengambil data ulasan dari database
  Future<void> fetchUlasan() async {
    final response = await http.get(
      Uri.parse('http://10.0.2.2/api_artikel/get_ulasan.php'),
    );

    // Jika request berhasil
    if (response.statusCode == 200) {
      setState(() {
        // Data JSON diubah menjadi List
        ulasanList = json.decode(response.body);
      });
    }
  }

  // ================= CREATE (TAMBAH ULASAN) =================
  // Fungsi CREATE dalam CRUD
  // Digunakan untuk menambahkan data ulasan ke database
  Future<void> submitUlasan() async {
    // Validasi: jika input kosong, tampilkan SnackBar
    if (namaController.text.isEmpty ||
        komentarController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua field wajib diisi')),
      );
      return;
    }

    // Aktifkan loading
    setState(() => isLoading = true);

    // Request POST ke API tambah ulasan
    final response = await http.post(
      Uri.parse('http://10.0.2.2/api_artikel/add_ulasan.php'),
      body: {
        'nama': namaController.text,
        'rating': rating.toString(),
        'komentar': komentarController.text,
      },
    );

    // Decode response JSON
    final data = json.decode(response.body);

    // Jika berhasil
    if (data['status'] == 'success') {
      // Kosongkan input
      namaController.clear();
      komentarController.clear();
      rating = 5;

      // Refresh data ulasan
      fetchUlasan();

      // Notifikasi berhasil
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ulasan berhasil ditambahkan')),
      );
    }

    // Matikan loading
    setState(() => isLoading = false);
  }

  // ================= UPDATE =================
  // Menampilkan dialog edit ulasan
  // Data lama dimasukkan ke form supaya bisa diedit
  void showEditDialog(Map ulasan) {
    // Mengisi TextField dengan data lama
    namaController.text = ulasan['nama'];
    komentarController.text = ulasan['komentar'];
    rating = int.parse(ulasan['rating']);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Ulasan'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: namaController,
                decoration: const InputDecoration(labelText: 'Nama'),
              ),
              const SizedBox(height: 8),

              // Pilihan rating bintang
              Row(
                children: List.generate(
                  5,
                      (i) => IconButton(
                    icon: Icon(
                      i + 1 <= rating
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.amber,
                    ),
                    onPressed: () {
                      setState(() => rating = i + 1);
                    },
                  ),
                ),
              ),

              TextField(
                controller: komentarController,
                decoration: const InputDecoration(labelText: 'Komentar'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            child: const Text('Batal'),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          ElevatedButton(
            child: const Text('Update'),
            onPressed: () async {
              // Memanggil fungsi update
              await updateUlasan(ulasan['id']);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  // Fungsi UPDATE dalam CRUD
  // Digunakan untuk mengubah data ulasan di database
  Future<void> updateUlasan(String id) async {
    final response = await http.post(
      Uri.parse('http://10.0.2.2/api_artikel/update_ulasan.php'),
      body: {
        'id': id,
        'nama': namaController.text,
        'rating': rating.toString(),
        'komentar': komentarController.text,
      },
    );

    final data = json.decode(response.body);

    if (data['status'] == 'success') {
      // Refresh data setelah update
      fetchUlasan();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ulasan berhasil diupdate')),
      );
    }
  }

  // ================= DELETE =================
  // Fungsi DELETE dalam CRUD
  // Digunakan untuk menghapus data ulasan dari database
  Future<void> deleteUlasan(String id) async {
    final response = await http.post(
      Uri.parse('http://10.0.2.2/api_artikel/delete_ulasan.php'),
      body: {'id': id},
    );

    final data = json.decode(response.body);

    if (data['status'] == 'success') {
      // Refresh data setelah hapus
      fetchUlasan();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ulasan berhasil dihapus')),
      );
    }
  }

  // ================= STAR WIDGET =================
  // Widget bintang untuk rating saat create ulasan
  Widget buildStar(int index) {
    return IconButton(
      icon: Icon(
        index <= rating ? Icons.star : Icons.star_border,
        color: Colors.amber,
      ),
      onPressed: () {
        setState(() => rating = index);
      },
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ulasan Pengguna'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ===== FORM CREATE =====
            // Bagian untuk CREATE ulasan
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'Tulis Ulasan',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    TextField(
                      controller: namaController,
                      decoration: const InputDecoration(
                        labelText: 'Nama',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: List.generate(
                        5,
                            (i) => buildStar(i + 1),
                      ),
                    ),

                    TextField(
                      controller: komentarController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Komentar',
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : submitUlasan,
                        child: const Text('Kirim'),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ===== LIST ULASAN =====
            // Bagian READ + UPDATE + DELETE
            const Text(
              'Daftar Ulasan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            ...ulasanList.map((u) {
              return Card(
                child: ListTile(
                  title: Text(u['nama']),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: List.generate(
                          int.parse(u['rating']),
                              (_) => const Icon(
                            Icons.star,
                            size: 16,
                            color: Colors.amber,
                          ),
                        ),
                      ),
                      Text(u['komentar']),
                    ],
                  ),
                  trailing: PopupMenuButton(
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        child: const Text('Edit'),
                        onTap: () {
                          Future.delayed(
                            Duration.zero,
                                () => showEditDialog(u),
                          );
                        },
                      ),
                      PopupMenuItem(
                        child: const Text('Hapus'),
                        onTap: () {
                          Future.delayed(
                            Duration.zero,
                                () => deleteUlasan(u['id']),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
