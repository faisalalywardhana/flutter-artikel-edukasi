import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TentangPage extends StatefulWidget {
  const TentangPage({super.key});

  @override
  State<TentangPage> createState() => _TentangPageState();
}

class _TentangPageState extends State<TentangPage> {
  Map<String, dynamic>? tentang;
  bool isLoading = false;

  // controller input
  final namaController = TextEditingController();
  final deskripsiController = TextEditingController();
  final pembuatController = TextEditingController();
  final versiController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fetchTentang();
  }

  // ================= GET DATA =================
  Future<void> fetchTentang() async {
    try {
      final response = await http.get(
        Uri.parse('http://10.0.2.2/api_artikel/get_tentang.php'),
      );

      final jsonData = json.decode(response.body);

      if (jsonData['status'] == 'success' &&
          jsonData['data'] != null &&
          jsonData['data'].isNotEmpty) {
        setState(() {
          tentang = jsonData['data'][0];

          // isi controller (AMAN DARI NULL)
          namaController.text = tentang?['nama_aplikasi'] ?? '';
          deskripsiController.text = tentang?['deskripsi'] ?? '';
          pembuatController.text = tentang?['pembuat'] ?? '';
          versiController.text = tentang?['versi'] ?? '';
        });
      } else {
        setState(() {
          tentang = null;
        });
      }
    } catch (e) {
      debugPrint('Error fetch tentang: $e');
    }
  }

  // ================= CREATE / UPDATE =================
  Future<void> simpanTentang() async {
    setState(() => isLoading = true);

    final response = await http.post(
      Uri.parse('http://10.0.2.2/api_artikel/update_tentang.php'),
      body: {
        'id': '1',
        'nama_aplikasi': namaController.text,
        'deskripsi': deskripsiController.text,
        'pembuat': pembuatController.text,
        'versi': versiController.text,
      },
    );

    final data = json.decode(response.body);

    if (data['status'] == 'success') {
      await fetchTentang(); // 🔥 WAJIB refresh
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data tentang berhasil disimpan')),
      );
    }

    setState(() => isLoading = false);
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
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
            const SizedBox(height: 10),

            TextField(
              controller: deskripsiController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: pembuatController,
              decoration: const InputDecoration(
                labelText: 'Pembuat',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: versiController,
              decoration: const InputDecoration(
                labelText: 'Versi',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: simpanTentang,
                child: const Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
