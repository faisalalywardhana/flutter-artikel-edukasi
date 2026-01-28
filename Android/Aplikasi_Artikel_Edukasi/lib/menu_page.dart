// ================= IMPORT PACKAGE =================

// Import package utama Flutter untuk UI (Scaffold, AppBar, dll)
import 'package:flutter/material.dart';

// Import halaman-halaman yang akan dipanggil dari menu
import 'artikel_page.dart';
import 'kategori_page.dart';
import 'login_page.dart';
import 'tentang_page.dart';
import 'ulasan_page.dart';

// Import SharedPreferences untuk menyimpan data login user
import 'package:shared_preferences/shared_preferences.dart';

// ================= MENU UTAMA =================
// Menggunakan StatefulWidget karena ada data dinamis (username)
class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {

  // Variabel untuk menyimpan username dari SharedPreferences
  String username = '';

  @override
  void initState() {
    super.initState();
    ambilUsername(); // ambil username saat halaman pertama kali dibuka
  }

  // ================= AMBIL USERNAME =================
  // Fungsi ini digunakan untuk mengambil username yang tersimpan
  // di SharedPreferences setelah login
  Future<void> ambilUsername() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      // Jika username tidak ada, maka diisi string kosong
      username = prefs.getString('username') ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ================= APP BAR =================
      appBar: AppBar(
        title: const Text('Menu Utama'),
        centerTitle: true,
        elevation: 0,
      ),

      // ================= BODY =================
      body: Container(

        // Background menggunakan gradasi warna
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE3F2FD),
              Color(0xFFF7F7FB),
            ],
          ),
        ),

        // Padding agar konten tidak menempel ke tepi layar
        padding: const EdgeInsets.all(16),

        // ================= FIX OVERFLOW =================
        // SingleChildScrollView agar tidak overflow di layar kecil
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ================= HEADER APLIKASI =================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.blue, Colors.blueAccent],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [

                    // Logo aplikasi
                    Image.asset(
                      'assets/images/logo.png',
                      width: 48,
                      height: 48,
                    ),

                    const SizedBox(width: 12),

                    // Judul dan deskripsi aplikasi
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Aplikasi Artikel Edukasi',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Belajar lebih mudah & praktis',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ================= TEKS SELAMAT DATANG =================
              // Jika username kosong, maka akan tampil "User"
              Text(
                'Selamat datang, ${username.isNotEmpty ? username : 'User'}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              // Judul menu
              const Text(
                'Menu Utama',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              // ================= GRID MENU =================
              // Menggunakan GridView untuk tampilan menu kotak
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [

                  // ================= MENU ARTIKEL =================
                  _menuItem(
                    icon: Icons.article,
                    label: 'Artikel',
                    color: Colors.blue,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ArtikelPage(),
                        ),
                      );
                    },
                  ),

                  // ================= MENU KATEGORI =================
                  _menuItem(
                    icon: Icons.category,
                    label: 'Kategori',
                    color: Colors.green,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const KategoriPage(),
                        ),
                      );
                    },
                  ),

                  // ================= MENU ULASAN =================
                  _menuItem(
                    icon: Icons.rate_review,
                    label: 'Ulasan',
                    color: Colors.purple,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const UlasanPage(),
                        ),
                      );
                    },
                  ),

                  // ================= MENU TENTANG =================
                  _menuItem(
                    icon: Icons.info,
                    label: 'Tentang',
                    color: Colors.orange,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TentangPage(),
                        ),
                      );
                    },
                  ),

                  // ================= MENU LOGOUT =================
                  _menuItem(
                    icon: Icons.logout,
                    label: 'Logout',
                    color: Colors.red,
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Logout'),
                          content: const Text(
                            'Apakah Anda ingin menyimpan login?',
                          ),
                          actions: [

                            // ================= TIDAK SIMPAN LOGIN =================
                            // Akan menghapus semua data login
                            TextButton(
                              onPressed: () async {
                                final prefs =
                                await SharedPreferences.getInstance();
                                await prefs.clear();

                                if (!context.mounted) return;

                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const LoginPage(),
                                  ),
                                );
                              },
                              child: const Text('Tidak'),
                            ),

                            // ================= SIMPAN LOGIN =================
                            // User tetap dianggap login walaupun logout menu
                            ElevatedButton(
                              onPressed: () async {
                                final prefs =
                                await SharedPreferences.getInstance();

                                await prefs.setBool('isLogin', true);

                                if (!context.mounted) return;

                                Navigator.pop(context); // menutup dialog
                              },
                              child: const Text('Simpan Login'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= WIDGET ITEM MENU =================
  // Widget reusable untuk membuat kotak menu
  static Widget _menuItem({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Icon menu dengan background lingkaran
            CircleAvatar(
              radius: 24,
              backgroundColor: color.withOpacity(0.15),
              child: Icon(icon, color: color, size: 26),
            ),

            const SizedBox(height: 10),

            // Nama menu
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
