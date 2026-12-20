// ============================================================
// FUNGSI: Halaman profil user di FurEver.
//         Menampilkan foto profil (placeholder), nama, email,
//         dan form edit nama, email, serta password.
//         Data diambil dari UserSession (singleton).
// ============================================================

import 'package:flutter/material.dart';
import '../models/user_session.dart';
import 'welcome_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final UserSession _session = UserSession();

  late TextEditingController _namaCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _passwordCtrl;
  late TextEditingController _passwordBaruCtrl;

  bool _passwordTerlihat     = false;
  bool _passwordBaruTerlihat = false;
  bool _isSimpan             = false;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _namaCtrl         = TextEditingController(text: _session.nama);
    _emailCtrl        = TextEditingController(text: _session.email);
    _passwordCtrl     = TextEditingController(text: _session.password);
    _passwordBaruCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _passwordBaruCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6ED),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE8742A),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Profil Saya',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              _buildFotoProfil(),
              const SizedBox(height: 8),
              Text(
                _session.nama.isNotEmpty ? _session.nama : 'Pengguna FurEver',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF3D1F0A),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _session.email.isNotEmpty ? _session.email : '-',
                style: const TextStyle(fontSize: 13, color: Color(0xFF9C7455)),
              ),
              const SizedBox(height: 28),
              _buildKartuEdit(),
              const SizedBox(height: 16),
              _buildTombolSimpan(),
              const SizedBox(height: 16),
              _buildTombolLogout(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ── FOTO PROFIL ──────────────────────────────────────────────
  Widget _buildFotoProfil() {
    final String inisial = _session.nama.isNotEmpty
        ? _session.nama.trim()[0].toUpperCase()
        : '?';

    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xFFE8742A).withOpacity(0.15),
            border: Border.all(color: const Color(0xFFE8742A), width: 3),
          ),
          child: Center(
            child: Text(
              inisial,
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w900,
                color: Color(0xFFE8742A),
              ),
            ),
          ),
        ),
        Container(
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFFE8742A),
          ),
          padding: const EdgeInsets.all(6),
          child: const Icon(Icons.camera_alt, color: Colors.white, size: 16),
        ),
      ],
    );
  }

  // ── KARTU FORM EDIT ──────────────────────────────────────────
  Widget _buildKartuEdit() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE8742A).withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Edit Informasi Akun',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: Color(0xFF3D1F0A),
              ),
            ),
            const SizedBox(height: 16),
            _buildField(
              controller: _namaCtrl,
              label: 'Nama Lengkap',
              ikon: Icons.person_outline,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Nama tidak boleh kosong';
                if (v.trim().length < 3) return 'Nama minimal 3 karakter';
                return null;
              },
            ),
            const SizedBox(height: 14),
            _buildField(
              controller: _emailCtrl,
              label: 'Email',
              ikon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Email tidak boleh kosong';
                if (!v.contains('@') || !v.contains('.')) return 'Format email tidak valid';
                return null;
              },
            ),
            const SizedBox(height: 14),
            const Divider(color: Color(0xFFE8D5C4)),
            const SizedBox(height: 10),
            const Text(
              'Ubah Password',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF9C7455),
              ),
            ),
            const SizedBox(height: 12),
            _buildFieldPassword(
              controller: _passwordCtrl,
              label: 'Password Saat Ini',
              terlihat: _passwordTerlihat,
              onToggle: () => setState(() => _passwordTerlihat = !_passwordTerlihat),
              validator: (v) {
                if (v == null || v.isEmpty) return 'Password tidak boleh kosong';
                if (v.length < 6) return 'Password minimal 6 karakter';
                return null;
              },
            ),
            const SizedBox(height: 14),
            _buildFieldPassword(
              controller: _passwordBaruCtrl,
              label: 'Password Baru (opsional)',
              terlihat: _passwordBaruTerlihat,
              onToggle: () => setState(() => _passwordBaruTerlihat = !_passwordBaruTerlihat),
              validator: (v) {
                if (v != null && v.isNotEmpty && v.length < 6) {
                  return 'Password baru minimal 6 karakter';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  // ── TOMBOL SIMPAN ────────────────────────────────────────────
  Widget _buildTombolSimpan() {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: _isSimpan ? null : _simpanPerubahan,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE8742A),
          disabledBackgroundColor: Colors.grey.shade300,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 2,
        ),
        child: _isSimpan
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2.5),
              )
            : const Text(
                'Simpan Perubahan',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Colors.white),
              ),
      ),
    );
  }

  // ── TOMBOL LOGOUT ────────────────────────────────────────────
  Widget _buildTombolLogout() {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: OutlinedButton.icon(
        onPressed: () => _konfirmasiLogout(context),
        icon: const Icon(Icons.logout, color: Colors.red),
        label: const Text(
          'Keluar Akun',
          style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.red),
        ),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.red),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }

  // ── DIALOG KONFIRMASI LOGOUT ─────────────────────────────────
  void _konfirmasiLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Keluar Akun?',
          style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF3D1F0A)),
        ),
        content: const Text(
          'Kamu akan keluar dari akun Furever-mu. Yakin?',
          style: TextStyle(color: Color(0xFF9C7455), height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal',
                style: TextStyle(color: Color(0xFF9C7455))),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              // Reset session
              _session.logout();
              // Redirect ke welcome screen, hapus semua route sebelumnya
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const WelcomeScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Ya, Keluar',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // ── LOGIKA SIMPAN ────────────────────────────────────────────
  Future<void> _simpanPerubahan() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSimpan = true);
    await Future.delayed(const Duration(milliseconds: 800));

    final passwordFinal = _passwordBaruCtrl.text.isNotEmpty
        ? _passwordBaruCtrl.text
        : _passwordCtrl.text;

    _session.updateProfil(
      nama: _namaCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: passwordFinal,
    );

    setState(() => _isSimpan = false);

    if (mounted) {
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profil berhasil diperbarui!'),
          backgroundColor: Color(0xFF7B3F1A),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  // ── HELPER FIELD ─────────────────────────────────────────────
  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData ikon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      autocorrect: false,
      enableSuggestions: false,
      autofillHints: null,
      decoration: _inputDecorasi(label: label, ikon: ikon),
      validator: validator,
    );
  }

  Widget _buildFieldPassword({
    required TextEditingController controller,
    required String label,
    required bool terlihat,
    required VoidCallback onToggle,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: !terlihat,
      decoration: _inputDecorasi(
        label: label,
        ikon: Icons.lock_outline,
        suffixIcon: IconButton(
          icon: Icon(
            terlihat ? Icons.visibility : Icons.visibility_off,
            color: const Color(0xFF9C7455),
          ),
          onPressed: onToggle,
        ),
      ),
      validator: validator,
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
      fillColor: const Color(0xFFFDF6ED),
    );
  }
}