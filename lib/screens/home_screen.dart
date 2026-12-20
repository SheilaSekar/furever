// ============================================================
// FUNGSI: Halaman utama aplikasi FurEver.
//         AnimalCard sekarang juga nerima prop sudahDiadopsi
//         dari AdopsiManager agar badge status sinkron.
// ============================================================

import 'package:flutter/material.dart';
import '../models/animal.dart';
import '../models/dummy_data.dart';
import '../models/wishlist_manager.dart';
import '../widgets/animal_card.dart';
import 'wishlist_screen.dart';
import '../models/adopsi_manager.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabAktif = 0;

  final AdopsiManager _adopsiManager = AdopsiManager();
  String _filterAktif = 'semua';
  String _kataCari = '';
  final TextEditingController _searchController = TextEditingController();
  final WishlistManager _wishlistManager = WishlistManager();

  List<Animal> get _hewanTerfilter {
    List<Animal> hasil = dummyAnimals;
    if (_filterAktif != 'semua') {
      hasil = hasil.where((a) => a.species == _filterAktif).toList();
    }
    if (_kataCari.isNotEmpty) {
      hasil = hasil
          .where((a) =>
              a.name.toLowerCase().contains(_kataCari.toLowerCase()) ||
              a.breed.toLowerCase().contains(_kataCari.toLowerCase()))
          .toList();
    }
    return hasil;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6ED),
      appBar: _tabAktif == 0 ? _buildAppBar() : null,
      body: _tabAktif == 0 ? _buildTabHome() : const ProfileScreen(),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: const Color(0xFFE8742A),
      elevation: 0,
      title: Row(
        children: [
          Image.asset(
            'assets/img/Logo_FurEver_White.png',
            width: 200,
            height: 200,
          ),
        ],
      ),
      actions: [
        _buildTombolWishlist(),
        IconButton(
          icon: const Icon(Icons.info_outline, color: Colors.white),
          onPressed: () => _tampilkanDialogTentang(context),
        ),
      ],
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _tabAktif,
        onTap: (index) {
          setState(() => _tabAktif = index);
        },
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFE8742A),
        unselectedItemColor: const Color(0xFF9C7455),
        selectedLabelStyle:
            const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
        unselectedLabelStyle:
            const TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildTabHome() {
    return Column(
      children: [
        _buildSearchField(),
        _buildFilterChips(),
        _buildJumlahHasil(),
        Expanded(child: _buildAnimalGrid()),
      ],
    );
  }

  Widget _buildTombolWishlist() {
    return Stack(
      alignment: Alignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.favorite_border, color: Colors.white),
          tooltip: 'Wishlist Saya',
          onPressed: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const WishlistScreen()),
            );
            setState(() {});
          },
        ),
        if (_wishlistManager.jumlah > 0)
          Positioned(
            top: 6,
            right: 6,
            child: Container(
              width: 18,
              height: 18,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  _wishlistManager.jumlah > 9
                      ? '9+'
                      : '${_wishlistManager.jumlah}',
                  style: const TextStyle(
                    color: Color(0xFFE8742A),
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() => _kataCari = value);
        },
        decoration: InputDecoration(
          hintText: 'Cari nama hewan...',
          hintStyle: const TextStyle(color: Color(0xFF9C7455)),
          prefixIcon: const Icon(Icons.search, color: Color(0xFFE8742A)),
          suffixIcon: _kataCari.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Color(0xFF9C7455)),
                  onPressed: () {
                    setState(() {
                      _kataCari = '';
                      _searchController.clear();
                    });
                  },
                )
              : null,
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    final List<Map<String, String>> filterList = [
      {'label': '🐾 Semua', 'value': 'semua'},
      {'label': '🐱 Kucing', 'value': 'kucing'},
      {'label': '🐶 Anjing', 'value': 'anjing'},
      {'label': '🐰 Kelinci', 'value': 'kelinci'},
      {'label': '🐦 Burung', 'value': 'burung'},
    ];

    return SizedBox(
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        itemCount: filterList.length,
        itemBuilder: (context, index) {
          final filter = filterList[index];
          final bool isAktif = _filterAktif == filter['value'];
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: GestureDetector(
              onTap: () {
                setState(() => _filterAktif = filter['value']!);
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: isAktif
                      ? const Color(0xFFE8742A)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isAktif
                        ? const Color(0xFFE8742A)
                        : const Color(0xFFE8D5C4),
                  ),
                ),
                child: Text(
                  filter['label']!,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: isAktif
                        ? Colors.white
                        : const Color(0xFF7B3F1A),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildJumlahHasil() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 4),
      child: Row(
        children: [
          Text(
            '${_hewanTerfilter.length} hewan ditemukan',
            style: const TextStyle(
              color: Color(0xFF9C7455),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimalGrid() {
    if (_hewanTerfilter.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('😿', style: TextStyle(fontSize: 60)),
            const SizedBox(height: 12),
            Text(
              'Hewan "$_kataCari" tidak ditemukan',
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF9C7455),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Coba kata kunci lain atau ubah filter',
              style: TextStyle(color: Color(0xFF9C7455), fontSize: 13),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 270,
      ),
      itemCount: _hewanTerfilter.length,
      itemBuilder: (context, index) {
        final animal = _hewanTerfilter[index];
        return AnimalCard(
          animal: animal,
          sudahDiajukan: _adopsiManager.sudahDiajukan(animal.id),
          sudahDiadopsi: _adopsiManager.sudahDiadopsi(animal.id), // ← BARU
        );
      },
    );
  }

  void _tampilkanDialogTentang(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Image.asset(
              'assets/img/Logo_FurEver.png',
              height: 70,
            ),
          ],
        ),
        content: const Text(
          'Aplikasi adopsi hewan peliharaan.\n\n'
          'Setiap hewan layak mendapatkan  rumah yang penuh kasih sayang. '
          'Temukan sahabat berbulumu di sini!\n\n'
          'Dibuat sebagai tugas Mobile Programming I\n'
          'Universitas Bina Sarana Informatika 2026',
          style: TextStyle(color: Color(0xFF3D1F0A), height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Tutup',
              style: TextStyle(
                color: Color(0xFFE8742A),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}