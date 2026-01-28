// ================= IMPORT =================
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// ================= FORM PAGE =================
class TentangFormPage extends StatefulWidget {
  final Map? data; // null = tambah, ada isi = edit

  const TentangFormPage({super.key, this.data});

  @override
  State<TentangFormPage> createState() => _TentangFormPageState();
}

class _TentangFormPageState extends State<TentangFormPage> {
  // Controller input
  final namaController = TextEditingController();
  final deskripsiController = TextEditingController();
  final pembuatController = TextEditingController();
  final versiController = TextEditingController();

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    // Kalau edit → isi data lama
    if (widget.data != null) {
      namaController.text = widget.data!['nama_aplikasi'];
      deskripsiController.text = widget.data!['deskripsi'];
      pembuatController.text = widget.data!['pembuat'];
      versiController.text = widget.data!['versi'];
    }
  }

  // ================= SIMPAN DATA =================
  Future<void> submit() async {
    if (namaController.text.isEmpty ||
        deskripsiController.text.isEmpty ||
        pembuatController.text.isEmpty ||
        versiController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua field wajib diisi')),
      );
      return;
    }

    setState(() => isLoading = true);

    final url = widget.data == null
        ? 'add_tentang.php'
        : 'update_tentang.php';

    final response = await http.post(
      Uri.parse('http://10.0.2.2/api_artikel/$url'),
      body: {
        if (widget.data != null) 'id': widget.data!['id'],
        'nama_aplikasi': namaController.text,
        'deskripsi': deskripsiController.text,
        'pembuat': pembuatController.text,
        'versi': versiController.text,
      },
    );

    final data = json.decode(response.body);

    if (data['status'] == 'success') {
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data berhasil disimpan')),
      );
    }

    setState(() => isLoading = false);
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.data == null ? 'Tambah Tentang' : 'Edit Tentang',
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Aplikasi',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: deskripsiController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: pembuatController,
              decoration: const InputDecoration(
                labelText: 'Pembuat',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: versiController,
              decoration: const InputDecoration(
                labelText: 'Versi',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : submit,
                child: Text(
                  isLoading ? 'Menyimpan...' : 'Simpan',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
