// Digunakan untuk mengubah data JSON dari API (hasil response login)
import 'dart:convert';

// Package utama Flutter untuk membangun tampilan UI
import 'package:flutter/material.dart';

// Package untuk request API (login ke server)
import 'package:http/http.dart' as http;

// Package untuk menyimpan data login secara lokal (session sederhana)
import 'package:shared_preferences/shared_preferences.dart';

// Import halaman menu utama setelah login berhasil
import 'menu_page.dart';

// Import halaman register akun
import 'register_page.dart';

// =======================
// HALAMAN LOGIN
// =======================
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  // Controller untuk input username
  final TextEditingController usernameController = TextEditingController();

  // Controller untuk input password
  final TextEditingController passwordController = TextEditingController();

  // Penanda loading saat proses login
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    // Saat halaman login dibuka
    // cek dulu apakah user sudah login sebelumnya
    cekLogin();
  }

  // ===============================
  // CEK STATUS LOGIN
  // ===============================
  Future<void> cekLogin() async {

    // Ambil data SharedPreferences
    final prefs = await SharedPreferences.getInstance();

    // Ambil status login (true / false)
    final isLogin = prefs.getBool('isLogin') ?? false;

    // Kalau sudah login, langsung ke menu utama
    if (isLogin) {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MenuPage()),
      );
    }
  }

  // ===============================
  // FUNGSI LOGIN
  // ===============================
  Future<void> login() async {

    // Validasi input tidak boleh kosong
    if (usernameController.text.isEmpty ||
        passwordController.text.isEmpty) {
      tampilSnackBar(
        'Username dan password wajib diisi',
        Colors.orange,
      );
      return;
    }

    // Aktifkan loading
    setState(() => isLoading = true);

    try {
      // Kirim request login ke API
      final response = await http.post(
        Uri.parse('http://10.0.2.2/api_artikel/login.php'),
        body: {
          'username': usernameController.text,
          'password': passwordController.text,
        },
      );

      // Decode hasil response dari server
      final data = json.decode(response.body);

      // Jika login berhasil
      if (data['status'] == true) {
        final prefs = await SharedPreferences.getInstance();

        // ================= SIMPAN LOGIN & USERNAME =================
        // Simpan status login
        await prefs.setBool('isLogin', true);

        // Simpan username untuk ditampilkan di menu utama
        await prefs.setString(
          'username',
          usernameController.text,
        );

        // Notifikasi login sukses
        tampilSnackBar('Login berhasil', Colors.green);

        // Delay sebentar biar snackbar kelihatan
        await Future.delayed(const Duration(seconds: 1));

        // Pindah ke halaman menu utama
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MenuPage()),
        );
      } else {
        // Jika login gagal
        tampilSnackBar('Username atau password salah', Colors.red);
      }
    } catch (e) {
      // Jika server tidak bisa diakses
      tampilSnackBar('Gagal terhubung ke server', Colors.red);
    }

    // Matikan loading setelah proses selesai
    setState(() => isLoading = false);
  }

  // ===============================
  // SNACKBAR
  // ===============================
  // Fungsi untuk menampilkan pesan notifikasi
  void tampilSnackBar(String pesan, Color warna) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          pesan,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: warna,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.only(top: 20, left: 16, right: 16),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ===============================
  // UI LOGIN
  // ===============================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // ================= BACKGROUND GRADIENT =================
          Container(
            height: MediaQuery.of(context).size.height * 0.45,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue, Colors.blueAccent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
          ),

          // ================= FORM LOGIN =================
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const SizedBox(height: 40),

                  // Logo aplikasi
                  Image.asset(
                    'assets/images/logo.png',
                    height: 90,
                  ),

                  const SizedBox(height: 12),

                  // Judul aplikasi
                  const Text(
                    'Aplikasi Artikel Edukasi',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Card form login
                  Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        children: [

                          // Input username
                          TextField(
                            controller: usernameController,
                            decoration: InputDecoration(
                              labelText: 'Username',
                              prefixIcon: const Icon(Icons.person),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Input password
                          TextField(
                            controller: passwordController,
                            obscureText: true,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              prefixIcon: const Icon(Icons.lock),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Tombol login
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: isLoading ? null : login,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: isLoading
                                  ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                                  : const Text(
                                'Login',
                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Link ke halaman register
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const RegisterPage(),
                                ),
                              );
                            },
                            child: const Text(
                              'Belum punya akun? Register',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
