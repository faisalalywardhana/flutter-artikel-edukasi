// Import dart:convert untuk mengolah data JSON dari API
import 'dart:convert';

// Import material flutter untuk kebutuhan UI
import 'package:flutter/material.dart';

// Import http untuk request ke server (POST data kategori)
import 'package:http/http.dart' as http;

// =======================
// HALAMAN FORM KATEGORI
// Digunakan untuk tambah & edit kategori
// =======================
class KategoriFormPage extends StatefulWidget {

  // Data kategori dikirim dari halaman sebelumnya
  // Kalau null berarti tambah, kalau ada berarti edit
  final Map? kategori;

  const KategoriFormPage({super.key, this.kategori});

  @override
  State<KategoriFormPage> createState() => _KategoriFormPageState();
}

class _KategoriFormPageState extends State<KategoriFormPage> {

  // Controller untuk input nama kategori
  final TextEditingController namaController = TextEditingController();

  // Status loading tombol simpan
  bool isLoading = false;

  // Getter untuk cek apakah halaman ini mode edit atau tambah
  bool get isEdit => widget.kategori != null;

  @override
  void initState() {
    super.initState();

    // Kalau mode edit
    // isi TextField dengan data lama dari database
    if (isEdit) {
      namaController.text = widget.kategori!['nama_kategori'];
    }
  }

  // ================= SIMPAN DATA =================
  // Fungsi untuk menyimpan atau mengupdate kategori
  Future<void> simpanKategori() async {

    // Validasi input tidak boleh kosong
    if (namaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama kategori wajib diisi')),
      );
      return;
    }

    // Aktifkan loading saat proses simpan
    setState(() => isLoading = true);

    // Tentukan URL API berdasarkan mode
    final url = isEdit
        ? 'http://10.0.2.2/api_artikel/update_kategori.php'
        : 'http://10.0.2.2/api_artikel/add_kategori.php';

    // Body request
    // Kalau edit kirim id + nama
    // Kalau tambah kirim nama saja
    final body = isEdit
        ? {
      'id': widget.kategori!['id'],
      'nama_kategori': namaController.text,
    }
        : {
      'nama_kategori': namaController.text,
    };

    // Kirim request POST ke server
    final response = await http.post(
      Uri.parse(url),
      body: body,
    );

    // Decode response dari API
    final data = json.decode(response.body);

    // Jika berhasil
    if (data['status'] == 'success') {

      // Kembali ke halaman sebelumnya
      Navigator.pop(context);

      // Tampilkan notifikasi sukses
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isEdit
                ? 'Kategori berhasil diupdate'
                : 'Kategori berhasil ditambahkan',
          ),
        ),
      );
    }

    // Matikan loading setelah proses selesai
    setState(() => isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // AppBar bagian atas
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Kategori' : 'Tambah Kategori'),
        centerTitle: true,
      ),

      // Body halaman
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // Input nama kategori
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Kategori',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // Tombol simpan
            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(

                // Tombol disable saat loading
                onPressed: isLoading ? null : simpanKategori,

                // Tampilan tombol saat loading / normal
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
