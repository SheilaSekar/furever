// ============================================================
// FUNGSI: Halaman login untuk masuk ke aplikasi FurEver.
//         [PERUBAHAN] Menyimpan email & password ke UserSession
//         agar bisa ditampilkan di halaman Profil.
// ============================================================

import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../models/user_session.dart'; // [BARU]

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();

  bool _passwordTerlihat = false;
  bool _isLoading        = false;

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6ED),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Masuk',
          style: TextStyle(
            color: Color(0xFFE8742A),
            fontWeight: FontWeight.w800,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: Color(0xFFE8742A)),
      ),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [
            const SizedBox(height: 10),
            _buildGambarIlustrasi(),
            const SizedBox(height: 24),
            _buildTeksHeader(),
            const SizedBox(height: 24),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  emailField(),
                  const SizedBox(height: 14),
                  passwordField(),
                  const SizedBox(height: 8),
                  _buildLupaPassword(),
                  const SizedBox(height: 24),
                  tombolSubmitLogin(),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildTeksDaftar(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildGambarIlustrasi() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.network(
        'assets/img/3.png',
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            height: 200,
            decoration: BoxDecoration(
              color: const Color(0xFFF5ECD7),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: CircularProgressIndicator(color: Color(0xFFE8742A)),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 200,
            decoration: BoxDecoration(
              color: const Color(0xFFF5ECD7),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text('🐱', style: TextStyle(fontSize: 80)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTeksHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Halo, Selamat Datang!',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: Color(0xFF3D1F0A),
          ),
        ),
        SizedBox(height: 4),
        Text(
          'Masuk untuk melanjutkan adopsi hewanmu.',
          style: TextStyle(
            fontSize: 13,
            color: Color(0xFF9C7455),
          ),
        ),
      ],
    );
  }

  Widget emailField() {
    return TextFormField(
      controller: _emailCtrl,
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        labelText: 'Email',
        labelStyle: const TextStyle(color: Color(0xFF9C7455)),
        prefixIcon: const Icon(Icons.email_outlined, color: Color(0xFFE8742A)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE8D5C4)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE8742A), width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Email tidak boleh kosong';
        if (!value.contains('@')) return 'Format email tidak valid';
        return null;
      },
    );
  }

  Widget passwordField() {
    return TextFormField(
      controller: _passwordCtrl,
      obscureText: !_passwordTerlihat,
      decoration: InputDecoration(
        labelText: 'Password',
        labelStyle: const TextStyle(color: Color(0xFF9C7455)),
        prefixIcon: const Icon(Icons.lock_outline, color: Color(0xFFE8742A)),
        suffixIcon: IconButton(
          icon: Icon(
            _passwordTerlihat ? Icons.visibility : Icons.visibility_off,
            color: const Color(0xFF9C7455),
          ),
          onPressed: () {
            setState(() => _passwordTerlihat = !_passwordTerlihat);
          },
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE8D5C4)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE8742A), width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Password tidak boleh kosong';
        if (value.length < 6) return 'Password minimal 6 karakter';
        return null;
      },
    );
  }

  Widget _buildLupaPassword() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Fitur reset password akan segera hadir!'),
              backgroundColor: Color(0xFF7B3F1A),
            ),
          );
        },
        child: const Text(
          'Lupa Password?',
          style: TextStyle(
            color: Color(0xFFE8742A),
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Widget tombolSubmitLogin() {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: _isLoading
            ? null
            : () async {
                if (_formKey.currentState!.validate()) {
                  setState(() => _isLoading = true);
                  await Future.delayed(const Duration(seconds: 1));

                  // [BARU] Simpan data login ke UserSession
                  UserSession().simpanDariLogin(
                    email: _emailCtrl.text.trim(),
                    password: _passwordCtrl.text,
                  );

                  setState(() => _isLoading = false);

                  if (mounted) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                      (route) => false,
                    );
                  }
                }
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE8742A),
          disabledBackgroundColor: Colors.grey.shade300,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 2,
        ),
        child: _isLoading
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                ),
              )
            : const Text(
                'Masuk',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }

  Widget _buildTeksDaftar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Belum punya akun? ',
          style: TextStyle(color: Color(0xFF9C7455), fontSize: 13),
        ),
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Text(
            'Daftar di sini',
            style: TextStyle(
              color: Color(0xFFE8742A),
              fontWeight: FontWeight.w800,
              fontSize: 13,
            ),
          ),
        ),
      ],
    );
  }
}