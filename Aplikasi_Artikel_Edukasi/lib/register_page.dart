// Digunakan untuk decode JSON
import 'dart:convert';

// Package UI Flutter
import 'package:flutter/material.dart';

// Package HTTP untuk request API
import 'package:http/http.dart' as http;

// Import halaman login
import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // Controller input
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();

  bool isLoading = false;

  // ===============================
  // FUNGSI REGISTER
  // ===============================
  Future<void> register() async {
    if (usernameController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      tampilSnackBar('Semua field wajib diisi', Colors.orange);
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      tampilSnackBar('Password tidak sama', Colors.red);
      return;
    }

    setState(() => isLoading = true);

    try {
      final response = await http.post(
        Uri.parse('http://10.0.2.2/api_artikel/register.php'),
        body: {
          'username': usernameController.text,
          'password': passwordController.text,
        },
      );

      final data = json.decode(response.body);

      if (data['status'] == true) {
        tampilSnackBar('Registrasi berhasil, silakan login', Colors.green);

        await Future.delayed(const Duration(seconds: 1));

        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
        );
      } else {
        tampilSnackBar(data['message'] ?? 'Registrasi gagal', Colors.red);
      }
    } catch (e) {
      tampilSnackBar('Gagal terhubung ke server', Colors.red);
    }

    setState(() => isLoading = false);
  }

  // ===============================
  // SNACKBAR
  // ===============================
  void tampilSnackBar(String pesan, Color warna) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan),
        backgroundColor: warna,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ===============================
  // UI REGISTER
  // ===============================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: usernameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Konfirmasi Password',
                prefixIcon: Icon(Icons.lock_outline),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: isLoading ? null : register,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Register'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
