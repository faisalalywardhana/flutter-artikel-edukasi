// Mengimpor package material Flutter
// Digunakan untuk membuat tampilan UI aplikasi
import 'package:flutter/material.dart';

// Mengimpor halaman artikel
import 'artikel_page.dart';

// Mengimpor halaman login
import 'login_page.dart';

// Halaman Home menggunakan StatelessWidget
// Karena tampilannya statis dan tidak berubah-ubah
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar bagian atas halaman
      appBar: AppBar(title: const Text('Home')),

      // Body halaman
      body: Padding(
        // Memberi jarak dari tepi layar
        padding: const EdgeInsets.all(16),

        // Grid menu dengan 2 kolom
        child: GridView.count(
          crossAxisCount: 2, // Jumlah kolom
          crossAxisSpacing: 12, // Jarak antar kolom
          mainAxisSpacing: 12, // Jarak antar baris
          children: [
            // Menu Artikel
            _menuItem(
              icon: Icons.article,
              title: 'Artikel',
              onTap: () {
                // Navigasi ke halaman Artikel
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ArtikelPage(),
                  ),
                );
              },
            ),

            // Menu Logout
            _menuItem(
              icon: Icons.logout,
              title: 'Logout',
              onTap: () {
                // Logout dan kembali ke halaman Login
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // Widget custom untuk item menu
  // Digunakan agar tampilan menu lebih rapi dan bisa dipakai ulang
  Widget _menuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      // Aksi ketika menu ditekan
      onTap: onTap,

      // Card sebagai tampilan menu
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon menu
            Icon(icon, size: 40),

            const SizedBox(height: 10),

            // Judul menu
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}