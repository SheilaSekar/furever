// ============================================================
// FUNGSI: Halaman pertama yang muncul saat aplikasi FurEver dibuka.
//         Menampilkan logo/gambar sambutan, deskripsi singkat,
//         dan dua tombol: Registrasi & Login.
//         Konsep identik dengan Pertemuan 9 modul (Halaman Welcome Sewa Mobil):
//         menggunakan ListView, SafeArea, Image.network, dan dua tombol.
// ============================================================

import 'package:flutter/material.dart';
import 'login_screen.dart';        
import 'registrasi_screen.dart';   

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6ED),

      body: SafeArea(
        bottom: false, 
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          children: [

            const SizedBox(height: 30),

            _buildLogoAplikasi(),

            const SizedBox(height: 28),

            _buildGambarIlustrasi(),

            const SizedBox(height: 28),

            _buildTeksSambutan(),

            const SizedBox(height: 40),

            const TombolRegistrasi(),

            const SizedBox(height: 14),

            const TombolLogin(),

            const SizedBox(height: 30),

            _buildTeksKebijakan(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoAplikasi() {
    return Column(
      children: [
        const SizedBox(height: 8),

        Image.asset(
          'assets/img/Logo_FurEver_Center.png',
          height: 100,
        ),
      ],
    );
  }

  Widget _buildGambarIlustrasi() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.network(
        'assets/img/4.png',
        height: 240,
        width: double.infinity,
        fit: BoxFit.cover, 
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            height: 240,
            decoration: BoxDecoration(
              color: const Color(0xFFF5ECD7),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFE8742A),
              ),
            ),
          );
        },

        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 240,
            decoration: BoxDecoration(
              color: const Color(0xFFF5ECD7),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('🐕🐈🐰🐦', style: TextStyle(fontSize: 48)),
                  SizedBox(height: 8),
                  Text(
                    'Hewan-hewan menunggumu!',
                    style: TextStyle(
                      color: Color(0xFF9C7455),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTeksSambutan() {
    return const Column(
      children: [

        Text(
          'Selamat Datang di Furever!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Color(0xFF7B3F1A), 
          ),
        ),
        SizedBox(height: 10),

        Text(
          'Temukan hewan peliharaan impianmu dan berikan mereka '
          'rumah yang hangat dan penuh kasih sayang. '
          'Come give these adorable animals a Furever home!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Fredoka',
            fontSize: 14,
            fontWeight:
                FontWeight.w400, 
            color: Color(0xFF9C7455),
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildTeksKebijakan() {
    return const Text(
      'Dengan mendaftar, kamu menyetujui Syarat & Ketentuan\n'
      'serta Kebijakan Privasi Furever.',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontSize: 11,
        color: Color(0xFF9C7455),
        height: 1.5,
      ),
    );
  }
}

class TombolRegistrasi extends StatelessWidget {
  const TombolRegistrasi({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,

      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const RegistrasiScreen(),
            ),
          );
        },

        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFE8742A), 
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 2,
        ),
        child: const Text(
          'Daftar Akun Baru',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class TombolLogin extends StatelessWidget {
  const TombolLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      width: MediaQuery.of(context).size.width,
      child: ElevatedButton(
        onPressed: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const LoginScreen(),
            ),
          );
        },

        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(

            side: const BorderSide(color: Color(0xFFE8742A), width: 2.5),
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0, 
        ),
        child: const Text(
          'Masuk Akun',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Color(0xFFE8742A), 
          ),
        ),
      ),
    );
  }
}