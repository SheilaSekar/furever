// ============================================================
// FUNGSI: Halaman yang menampilkan semua hewan yang sudah
//         ditambahkan ke wishlist/favorit oleh pengguna.
//
//         Menggunakan StatefulWidget agar bisa refresh tampilan
//         saat hewan dihapus dari wishlist langsung di halaman ini.
// ============================================================

import 'package:flutter/material.dart';
import '../models/animal.dart';
import '../models/wishlist_manager.dart';
import '../widgets/animal_card.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {

  final WishlistManager _wishlistManager = WishlistManager();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6ED), 

      // ── APP BAR ────────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: const Color(0xFFE8742A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Wishlist Saya',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 20,
          ),
        ),

        actions: [
          if (!_wishlistManager.kosong)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_wishlistManager.jumlah} hewan',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),

      // ── BODY ───────────────────────────────────────────────
      body: _wishlistManager.kosong
          ? _buildTampilKosong()
          : _buildDaftarWishlist(),
    );
  }

  // ── TAMPILAN KOSONG ─────────────────────────────────────────

  Widget _buildTampilKosong() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: const Color(0xFFF5ECD7),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.favorite_border,
              size: 50,
              color: Color(0xFFE8742A),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Wishlist Masih Kosong',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Color(0xFF3D1F0A),
            ),
          ),
          const SizedBox(height: 8),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              'Kamu belum menambahkan hewan apapun ke wishlist.\nTap ikon ♡ di halaman detail hewan untuk menyimpannya!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF9C7455),
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 28),

          ElevatedButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.pets, color: Colors.white, size: 18),
            label: const Text(
              'Jelajahi Hewan',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE8742A),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── DAFTAR WISHLIST ─────────────────────────────────────────
  
  Widget _buildDaftarWishlist() {
    final List<Animal> wishlistItems = _wishlistManager.items;

    return Column(
      children: [
        // ── HEADER RINGKASAN ──────────────────────────────────
        _buildHeaderRingkasan(),

        // ── GRID HEWAN WISHLIST ───────────────────────────────
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
            physics: const BouncingScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              mainAxisExtent: 270, 
            ),
            itemCount: wishlistItems.length,
            itemBuilder: (context, index) {
              final animal = wishlistItems[index];
              return _buildKartuWishlist(animal);
            },
          ),
        ),
      ],
    );
  }

  // ── HEADER RINGKASAN ────────────────────────────────────────
  Widget _buildHeaderRingkasan() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF3E8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8D5C4)),
      ),
      child: Row(
        children: [
          const Text('❤️', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_wishlistManager.jumlah} Hewan Favorit',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF7B3F1A),
                  ),
                ),
                const Text(
                  'Tap kartu untuk lihat detail atau hapus dari wishlist',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF9C7455),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── KARTU WISHLIST ──────────────────────────────────────────
  // Kartu hewan di wishlist dengan tombol hapus (X) di pojok kanan atas
  Widget _buildKartuWishlist(Animal animal) {
    return Stack(
      children: [

        AnimalCard(animal: animal),

        Positioned(
          top: 6,
          right: 6,
          child: GestureDetector(
            onTap: () {
              _hapusDariWishlist(animal);
            },
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.favorite,
                size: 16,
                color: Color(0xFFE8742A),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ── HAPUS DARI WISHLIST ─────────────────────────────────────
  
  void _hapusDariWishlist(Animal animal) {
    _wishlistManager.hapusDariWishlist(animal);

    setState(() {});

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${animal.name} dihapus dari wishlist.'),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFF7B3F1A),
      ),
    );
  }
}