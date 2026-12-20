// ============================================================
// FUNGSI: Halaman pendaftaran akun baru di aplikasi FurEver.
//         [PERUBAHAN] Menyimpan nama, email, noHp, dan password
//         ke UserSession saat registrasi berhasil, sehingga
//         data langsung tersedia di halaman Profil.
// ============================================================

import 'package:flutter/material.dart';
import 'login_screen.dart';
import '../models/user_session.dart'; // [BARU]

class RegistrasiScreen extends StatefulWidget {
  const RegistrasiScreen({super.key});

  @override
  State<RegistrasiScreen> createState() => _RegistrasiScreenState();
}

class _RegistrasiScreenState extends State<RegistrasiScreen> {
  final _namaCtrl                 = TextEditingController();
  final _emailCtrl                = TextEditingController();
  final _noHpCtrl                 = TextEditingController();
  final _passwordCtrl             = TextEditingController();
  final _konfirmasiPasswordCtrl   = TextEditingController();

  bool _passwordTerlihat           = false;
  bool _konfirmasiPasswordTerlihat = false;
  bool _isLoading                  = false;

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _namaCtrl.dispose();
    _emailCtrl.dispose();
    _noHpCtrl.dispose();
    _passwordCtrl.dispose();
    _konfirmasiPasswordCtrl.dispose();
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
          'Daftar Akun',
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
            const SizedBox(height: 8),
            _buildGambarIlustrasi(),
            const SizedBox(height: 20),
            _buildTeksHeader(),
            const SizedBox(height: 20),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  namaField(),
                  const SizedBox(height: 14),
                  emailField(),
                  const SizedBox(height: 14),
                  noHpField(),
                  const SizedBox(height: 14),
                  passwordField(),
                  const SizedBox(height: 14),
                  konfirmasiPasswordField(),
                  const SizedBox(height: 28),
                  tombolDaftar(),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildTeksSudahPunyaAkun(),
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
        'assets/img/2.png',
        height: 190,
        width: double.infinity,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            height: 190,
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
            height: 190,
            decoration: BoxDecoration(
              color: const Color(0xFFF5ECD7),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(
              child: Text('🐶', style: TextStyle(fontSize: 80)),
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
          'Buat Akun Baru',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: Color(0xFF3D1F0A),
          ),
        ),
        SizedBox(height: 4),
        Text(
          'Daftar gratis dan mulai perjalanan adopsimu!',
          style: TextStyle(
            fontSize: 13,
            color: Color(0xFF9C7455),
          ),
        ),
      ],
    );
  }

  Widget namaField() {
    return TextFormField(
      controller: _namaCtrl,
      textCapitalization: TextCapitalization.words,
      decoration: _inputDecorasi(label: 'Nama Lengkap', ikon: Icons.person_outline),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Nama tidak boleh kosong';
        if (value.trim().length < 3) return 'Nama minimal 3 karakter';
        return null;
      },
    );
  }

  Widget emailField() {
    return TextFormField(
      controller: _emailCtrl,
      keyboardType: TextInputType.emailAddress,
      decoration: _inputDecorasi(label: 'Email', ikon: Icons.email_outlined),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Email tidak boleh kosong';
        if (!value.contains('@') || !value.contains('.')) return 'Format email tidak valid';
        return null;
      },
    );
  }

  Widget noHpField() {
    return TextFormField(
      controller: _noHpCtrl,
      keyboardType: TextInputType.phone,
      decoration: _inputDecorasi(label: 'Nomor HP / WhatsApp', ikon: Icons.phone_outlined),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Nomor HP tidak boleh kosong';
        if (value.length < 10) return 'Nomor HP minimal 10 digit';
        return null;
      },
    );
  }

  Widget passwordField() {
    return TextFormField(
      controller: _passwordCtrl,
      obscureText: !_passwordTerlihat,
      decoration: _inputDecorasi(
        label: 'Password',
        ikon: Icons.lock_outline,
        suffixIcon: IconButton(
          icon: Icon(
            _passwordTerlihat ? Icons.visibility : Icons.visibility_off,
            color: const Color(0xFF9C7455),
          ),
          onPressed: () => setState(() => _passwordTerlihat = !_passwordTerlihat),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Password tidak boleh kosong';
        if (value.length < 6) return 'Password minimal 6 karakter';
        return null;
      },
    );
  }

  Widget konfirmasiPasswordField() {
    return TextFormField(
      controller: _konfirmasiPasswordCtrl,
      obscureText: !_konfirmasiPasswordTerlihat,
      decoration: _inputDecorasi(
        label: 'Konfirmasi Password',
        ikon: Icons.lock_person_outlined,
        suffixIcon: IconButton(
          icon: Icon(
            _konfirmasiPasswordTerlihat ? Icons.visibility : Icons.visibility_off,
            color: const Color(0xFF9C7455),
          ),
          onPressed: () => setState(
            () => _konfirmasiPasswordTerlihat = !_konfirmasiPasswordTerlihat,
          ),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Konfirmasi password tidak boleh kosong';
        if (value != _passwordCtrl.text) return 'Password tidak cocok';
        return null;
      },
    );
  }

  Widget tombolDaftar() {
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

                  // [BARU] Simpan semua data registrasi ke UserSession
                  UserSession().simpanDariRegistrasi(
                    nama: _namaCtrl.text.trim(),
                    email: _emailCtrl.text.trim(),
                    password: _passwordCtrl.text,
                    noHp: _noHpCtrl.text.trim(),
                  );

                  setState(() => _isLoading = false);

                  if (mounted) {
                    _tampilkanDialogSukses();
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
                'Daftar Sekarang',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }

  Widget _buildTeksSudahPunyaAkun() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Sudah punya akun? ',
          style: TextStyle(color: Color(0xFF9C7455), fontSize: 13),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          },
          child: const Text(
            'Masuk di sini',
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

  InputDecoration _inputDecorasi({
    required String label,
    required IconData ikon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Color(0xFF9C7455)),
      prefixIcon: Icon(ikon, color: const Color(0xFFE8742A)),
      suffixIcon: suffixIcon,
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
    );
  }

  void _tampilkanDialogSukses() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🎉', style: TextStyle(fontSize: 60)),
            const SizedBox(height: 12),
            Text(
              'Hore, ${_namaCtrl.text.split(' ').first}!',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: Color(0xFF3D1F0A),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Akunmu berhasil dibuat.\nSelamat datang di Furever!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF9C7455),
                height: 1.5,
              ),
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE8742A),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Lanjut ke Login',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}