// ============================================================
// FUNGSI: Menyimpan daftar hewan yang sudah di-wishlist/favoritkan.
//         Menggunakan pola Singleton agar state wishlist bisa
//         diakses dari mana saja (DetailScreen, HomeScreen, WishlistScreen)
//         tanpa kehilangan data saat berpindah halaman.
//
//         Ini adalah solusi state management sederhana yang cocok
//         untuk aplikasi skala kecil tanpa package tambahan.
// ============================================================

import 'animal.dart';

class WishlistManager {
  static final WishlistManager _instance = WishlistManager._internal();

  factory WishlistManager() => _instance;

  WishlistManager._internal();

  final List<Animal> _wishlistItems = [];

  List<Animal> get items => List.unmodifiable(_wishlistItems);

  int get jumlah => _wishlistItems.length;

  bool get kosong => _wishlistItems.isEmpty;

  bool sudahDiWishlist(Animal animal) {
    return _wishlistItems.any((item) => item.id == animal.id);
  }

  void tambahKeWishlist(Animal animal) {
    if (!sudahDiWishlist(animal)) {
      _wishlistItems.add(animal);
    }
  }

  void hapusDariWishlist(Animal animal) {
    _wishlistItems.removeWhere((item) => item.id == animal.id);
  }

  bool toggleWishlist(Animal animal) {
    if (sudahDiWishlist(animal)) {
      hapusDariWishlist(animal);
      return false; 
    } else {
      tambahKeWishlist(animal);
      return true; 
    }
  }
}